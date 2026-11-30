#include "platform.h"
#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "sleep.h"
#include <stdint.h>
#include "PmodCAN.h"
#include "xuartps.h"
#include <string.h>
#include <stdint.h>
#include <math.h>
#include <time.h>
#include "xtime_l.h"
#include "mpu_6050.h"
#include "xuartps_hw.h"
#include "xuartlite_l.h"
#include <stdlib.h>
#include <stdbool.h>
#include "xgpio.h"
#include "xscutimer.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xtime_l.h"

#include <stdio.h>
#include "xil_printf.h"
#include "ff.h"


#define GPIO_BASE XPAR_PMODCAN_0_AXI_LITE_GPIO_BASEADDR

#define PS_UART_BASE XPAR_PS7_UART_1_BASEADDR

#define UWB1_BASE XPAR_AXI_UARTLITE_0_BASEADDR
#define UWB2_BASE XPAR_AXI_UARTLITE_1_BASEADDR
#define UWB3_BASE XPAR_AXI_UARTLITE_2_BASEADDR

#define UWB_TAG_ADDR "TAG00001"



PmodCAN myCAN;
XUartPs Uart;

//MPU Configs
#define DEG_PER_RAD 	57.2957795f	// convert
#define DT				0.004f		// 250 Hz sample rate--check SMPLRT_DIV
#define ALPHA			0.98f		// complementary filter


//PID Memory Space
#define PID_BASE        0x43C00000

#define PID_CONTROL 	(PID_BASE + 0x00)
#define PID_ANGLE       (PID_BASE + 0x04)
#define PID_TARGET		(PID_BASE + 0x14)
#define PID_VELOCITY 	(PID_BASE + 0x20)
#define PID_NEW_VELOCITY (PID_BASE + 0x24)
#define PID_TIME   (PID_BASE + 0x18)   // slv_reg6 -> lower 32 bits of pid_time
#define PID_DEBUG_ANGLE (PID_BASE + 0x28)
#define PID_DEBUG_KP    (PID_BASE + 0x2C)
#define PID_DEBUG_KD    (PID_BASE + 0x30)
#define PID_DEBUG_KI    (PID_BASE + 0x34)
#define PID_VELOCITY_READY_TIMEOUT  10000
//#define PID_CONTROL     (PID_BASE + 0x00)
//#define PID_ANGLE       (PID_BASE + 0x04)
//#define PID_TARGET      (PID_BASE + 0x14)
//#define PID_TIME_LO     (PID_BASE + 0x18)
//#define PID_TIME_HI     (PID_BASE + 0x1C)
//#define PID_VELOCITY    (PID_BASE + 0x20)
//#define PID_NEW_VEL     (PID_BASE + 0x24)


#define ANGLE_SCALE     100
#define VELOCITY_SCALE  100

#define MAX_DPS 		648000.0f

#define PITCH_SETPOINT	0.0f		// upright target angle (deg)
#define PID_SETTLE_ITERS         10   // short busy-wait to let the PL pipeline catch up after a write


/* Anchor coordinates in centimeters. All coordinates must be measured
 * from the same origin and must match the physical installation.
 *
 * This A1-A3 version assumes the tag height is known/fixed. It computes
 * horizontal X/Y position instead of attempting unstable 3D positioning.
 */
#define A1_X   0.0f
#define A1_Y   48.0f
#define A1_Z   5.0f

#define A2_X   25.0f
#define A2_Y   0.0f
#define A2_Z   5.0f

#define A3_X  -26.0f
#define A3_Y   0.0f
#define A3_Z   5.0f

/* Corrected distance = raw distance + startup-calculated offset. */

/* Place the tag antenna at this measured position before starting the app.
 * Use the SAME origin and axes as the anchor coordinates above.
 * The tag must remain stationary throughout the calibration minute.
 */
#define CAL_TAG_X_CM       0.0f
#define CAL_TAG_Y_CM     250.0f
#define CAL_TAG_Z_CM       0.0f   /* Also used as the assumed position Z. */
#define CAL_SECONDS       60U
#define CAL_MAX_SAMPLES  128
#define CAL_MIN_VALID     20
#define CAL_MAX_CYCLES    200

/* Offsets are calculated from raw distances at startup, not hardcoded. */
static float anchor_offset_cm[3] = {0.0f, 0.0f, 0.0f};
static int calibration_samples[3][CAL_MAX_SAMPLES];

/* Normal-tracking median filter: one rolling window per anchor. */
#define TRACK_MEDIAN_WINDOW 3
static int tracking_samples[3][TRACK_MEDIAN_WINDOW];
static int tracking_counts[3] = {0, 0, 0};
static int tracking_next[3] = {0, 0, 0};

/* Alpha-beta position filter. The ranging cycle is approximately 0.6--0.7 s. */
#define POSITION_DT_SEC          0.65f
#define AB_ALPHA                 0.45f
#define AB_BETA                  0.08f

#define UWB_GPIO_DEVICE_ID XPAR_AXI_GPIO_0_DEVICE_ID
#define UWB_GPIO_CHANNEL   1

#define STOP_RADIUS_FEET   4.0f
#define STOP_RADIUS_CM     150.0f   /* 121.92 cm */

XGpio UwbResetGpio;

/* Enum values are what get written to the log: 0=CENTER, 1=LEFT, 2=RIGHT. */
typedef enum { USER_CENTER, USER_LEFT, USER_RIGHT } UserSide;

/* Written by main (uwbCheck), read by the balance ISR -> must be volatile. */
static volatile UserSide user_side     = USER_CENTER;  /* debounced/confirmed */
static volatile UserSide raw_user_side = USER_CENTER;  /* single-cycle reading */
static volatile bool     tag_pos_valid = false;

/* The side only changes after this many identical raw readings in a row. */
#define SIDE_CONFIRM_COUNT 3

static UserSide candidate_side  = USER_CENTER;
static int      candidate_count = 0;
static UserSide confirmed_side  = USER_CENTER;

static void reset_side_debounce(void)
{
	candidate_side  = USER_CENTER;
	candidate_count = 0;
	confirmed_side  = USER_CENTER;
	user_side       = USER_CENTER;
	raw_user_side   = USER_CENTER;
	tag_pos_valid   = false;
}

/* Only commit a new side after SIDE_CONFIRM_COUNT identical raw readings in a row. */
static UserSide debounce_side(UserSide raw)
{
	if (raw == candidate_side) {
		if (candidate_count < SIDE_CONFIRM_COUNT) {
			candidate_count++;
		}
	} else {
		candidate_side  = raw;
		candidate_count = 1;
	}

	if (candidate_count >= SIDE_CONFIRM_COUNT) {
		confirmed_side = candidate_side;
	}
	return confirmed_side;
}



int reset_all_uwb_modules(void)
{
	int status;

	// Initialize AXI GPIO
	status = XGpio_Initialize(&UwbResetGpio, UWB_GPIO_DEVICE_ID);
	if (status != XST_SUCCESS) {
		return XST_FAILURE;
	}

	// Direction mask: 0 = output, 1 = input
	XGpio_SetDataDirection(
			&UwbResetGpio,
			UWB_GPIO_CHANNEL,
			0x0
	);

	// Keep reset released initially
	XGpio_DiscreteWrite(
			&UwbResetGpio,
			UWB_GPIO_CHANNEL,
			0x1
	);

	usleep(10000);       // 10 ms

	// Assert active-low reset
	XGpio_DiscreteWrite(
			&UwbResetGpio,
			UWB_GPIO_CHANNEL,
			0x0
	);

	usleep(100000);      // Hold reset low for 100 ms

	// Release reset
	XGpio_DiscreteWrite(
			&UwbResetGpio,
			UWB_GPIO_CHANNEL,
			0x1
	);

	// Allow all four RYUW122 modules to boot
	usleep(1500000);     // 1.5 seconds

	return XST_SUCCESS;
}


typedef struct {
	float x;
	float y;
	float z;
} Point3D;

static bool position_filter_valid = false;

/* Latest solver results, saved for the UWB log (written by print_tag_position,
 * read by log_uwb_cycle; both run in main, so no ISR sharing). */
static float dbg_c[3]  = {0.0f, 0.0f, 0.0f};   /* offset-corrected distances */
static float dbg_raw_x = 0.0f, dbg_raw_y = 0.0f; /* solver output, before alpha-beta */
static float dbg_x     = 0.0f, dbg_y     = 0.0f; /* after alpha-beta filter */
static int   dbg_valid = 0;                      /* 1 if the position was solved this cycle */
static Point3D filtered_position = {0.0f, 0.0f, 0.0f};
static Point3D position_velocity = {0.0f, 0.0f, 0.0f};

/* True if the tag's horizontal (X/Y) position is inside the stop circle
 * centered on the origin. Z is ignored because it is a fixed assumed value,
 * not a measurement. */
bool isWithinStopRadius(Point3D p)
{
	float distanceSquared = p.x * p.x + p.y * p.y;

	return distanceSquared <= (STOP_RADIUS_CM * STOP_RADIUS_CM);
}

static void uwb_send_byte(u32 uart_base, u8 c)
{
	while (XUartLite_IsTransmitFull(uart_base)) {
		/* Wait for TX FIFO space. */
	}
	XUartLite_WriteReg(uart_base, XUL_TX_FIFO_OFFSET, c);
}

static void uwb_send_cmd(u32 uart_base, const char *label, const char *cmd)
{
	(void)label;

	while (*cmd != '\0') {
		uwb_send_byte(uart_base, (u8)*cmd++);
		//usleep(1000);
	}

	uwb_send_byte(uart_base, '\r');
	//usleep(1000);
	uwb_send_byte(uart_base, '\n');
	//usleep(1000);
}

static void uwb_read_for_ms(u32 uart_base, int ms)
{
	int elapsed = 0;

	while (elapsed < ms) {
		while (!XUartLite_IsReceiveEmpty(uart_base)) {
			(void)XUartLite_ReadReg(uart_base, XUL_RX_FIFO_OFFSET);
		}
		usleep(1000);
		elapsed++;
	}
}

static int uwb_read_line(u32 uart_base, char *buf, int max_len, int timeout_ms)
{
	int idx = 0;
	int elapsed = 0;

	while ((elapsed < timeout_ms) && (idx < max_len - 1)) {
		if (!XUartLite_IsReceiveEmpty(uart_base)) {
			char c = (char)XUartLite_ReadReg(uart_base,
					XUL_RX_FIFO_OFFSET);

			if (c == '\n') {
				break;
			}
			if (c != '\r') {
				buf[idx++] = c;
			}
		} else {
			usleep(1000);
			elapsed++;
		}
	}

	buf[idx] = '\0';
	return idx;
}

static int parse_anchor_distance_cm(const char *line)
{
	const char *p;

	if (strstr(line, "+ANCHOR_RCV=") == NULL) {
		return -1;
	}

	p = strrchr(line, ',');
	if (p == NULL) {
		return -1;
	}

	return atoi(p + 1);
}

static void configure_anchor(u32 uart_base, const char *label,
		int anchor_number)
{
	const char *address_command;

	switch (anchor_number) {
	case 1:
		address_command = "AT+ADDRESS=ANC00001";
		break;
	case 2:
		address_command = "AT+ADDRESS=ANC00002";
		break;
	case 3:
		address_command = "AT+ADDRESS=ANC00003";
		break;
	default:
		xil_printf("ERROR: Invalid anchor number\r\n");
		return;
	}

	xil_printf("Configuring %s...\r\n", label);

	uwb_send_cmd(uart_base, label, "AT");
	uwb_read_for_ms(uart_base, 500);

	uwb_send_cmd(uart_base, label, "AT+MODE=1");
	uwb_read_for_ms(uart_base, 500);

	uwb_send_cmd(uart_base, label, "AT+NETWORKID=REYAX123");
	uwb_read_for_ms(uart_base, 500);

	uwb_send_cmd(uart_base, label, address_command);
	uwb_read_for_ms(uart_base, 500);

	uwb_send_cmd(uart_base, label,
			"AT+CPIN=00000000000000000000000000000000");
	uwb_read_for_ms(uart_base, 500);

	uwb_send_cmd(uart_base, label, "AT+RSSI=0");
	uwb_read_for_ms(uart_base, 500);
}

static int get_distance_from_anchor(u32 uart_base, const char *label)
{
	char line[128];
	int total_wait = 0;
	int distance_cm = -1;

	/* Remove any stale response before starting a new measurement. */
	uwb_read_for_ms(uart_base, 20);

	uwb_send_cmd(uart_base, label,
			"AT+ANCHOR_SEND=TAG00001,5,HELLO");

	while (total_wait < 1500) {
		int len = uwb_read_line(uart_base, line, sizeof(line), 300);

		if (len > 0) {
			int parsed = parse_anchor_distance_cm(line);
			if (parsed >= 0) {
				distance_cm = parsed;
				break;
			}
		}

		total_wait += 300;
	}

	return distance_cm;
}

/* Sort calibration samples in place and return their median. */
static float median_cm(int *values, int count)
{
	int i;
	for (i = 1; i < count; ++i) {
		int value = values[i];
		int j = i;
		while (j > 0 && values[j - 1] > value) {
			values[j] = values[j - 1];
			--j;
		}
		values[j] = value;
	}
	if (count & 1) return (float)values[count / 2];
	return ((float)values[count / 2 - 1] + (float)values[count / 2]) * 0.5f;
}

/* Clear the normal-ranging filter after calibration or a UWB reset. */
static void reset_tracking_filters(void)
{
	memset(tracking_samples, 0, sizeof(tracking_samples));
	memset(tracking_counts, 0, sizeof(tracking_counts));
	memset(tracking_next, 0, sizeof(tracking_next));
}

/*
 * Add one raw reading to an anchor's rolling window and return its median.
 * The first four readings use a partially filled window. Starting with the
 * third reading, this is a full 3-sample rolling median.
 */
static int tracking_median_cm(int anchor_index, int raw_distance_cm)
{
	int sorted[TRACK_MEDIAN_WINDOW];
	int count;
	int i;

	if (anchor_index < 0 || anchor_index >= 3 || raw_distance_cm <= 0) {
		return -1;
	}

	tracking_samples[anchor_index][tracking_next[anchor_index]] =
			raw_distance_cm;
	tracking_next[anchor_index] =
			(tracking_next[anchor_index] + 1) % TRACK_MEDIAN_WINDOW;

	if (tracking_counts[anchor_index] < TRACK_MEDIAN_WINDOW) {
		tracking_counts[anchor_index]++;
	}

	count = tracking_counts[anchor_index];
	for (i = 0; i < count; ++i) {
		sorted[i] = tracking_samples[anchor_index][i];
	}

	return (int)(median_cm(sorted, count) + 0.5f);
}

static void reset_position_filter(void)
{
	position_filter_valid = false;
	filtered_position.x = 0.0f;
	filtered_position.y = 0.0f;
	filtered_position.z = CAL_TAG_Z_CM;
	position_velocity.x = 0.0f;
	position_velocity.y = 0.0f;
	position_velocity.z = 0.0f;
}

/*
 * Alpha-beta filter. Every valid nonlinear-solver result is accepted; the
 * filter smooths the position and estimates its velocity.
 */
static bool filter_position(const Point3D *measurement, Point3D *output)
{
	Point3D predicted;
	float dx;
	float dy;
	float ex;
	float ey;

	if (!position_filter_valid) {
		filtered_position = *measurement;
		position_velocity.x = 0.0f;
		position_velocity.y = 0.0f;
		position_velocity.z = 0.0f;
		position_filter_valid = true;
		*output = filtered_position;
		return true;
	}

	predicted.x = filtered_position.x +
			position_velocity.x * POSITION_DT_SEC;
	predicted.y = filtered_position.y +
			position_velocity.y * POSITION_DT_SEC;
	predicted.z = CAL_TAG_Z_CM;

	dx = measurement->x - predicted.x;
	dy = measurement->y - predicted.y;

	ex = AB_ALPHA * dx;
	ey = AB_ALPHA * dy;
	filtered_position.x = predicted.x + ex;
	filtered_position.y = predicted.y + ey;
	filtered_position.z = CAL_TAG_Z_CM;
	position_velocity.x += (AB_BETA / POSITION_DT_SEC) * dx;
	position_velocity.y += (AB_BETA / POSITION_DT_SEC) * dy;

	*output = filtered_position;
	return true;
}

/* xil_printf does not support floating-point format specifiers. */
static void print_cm_1dp(float value)
{
	int tenths = (int)(fabsf(value) * 10.0f + 0.5f);
	xil_printf("%s%d.%d", value < 0.0f ? "-" : "",
			tenths / 10, tenths % 10);
}

/* Calibrate each anchor using a stationary tag at a known location. */
static int calibrate_anchors(void)
{
	static const u32 bases[3] = {
			UWB1_BASE, UWB2_BASE, UWB3_BASE
	};
	static const char *labels[3] = {
			"ANCHOR1", "ANCHOR2", "ANCHOR3"
	};
	static const float xs[3] = {A1_X, A2_X, A3_X};
	static const float ys[3] = {A1_Y, A2_Y, A3_Y};
	static const float zs[3] = {A1_Z, A2_Z, A3_Z};
	int counts[3] = {0, 0, 0};
	float offsets[3];
	XTime start, now;
	int cycles = 0;
	int i;

	xil_printf("\r\n[CALIBRATION] Hold tag at (%d,%d,%d) cm for up to %d seconds.\r\n",
			(int)CAL_TAG_X_CM, (int)CAL_TAG_Y_CM,
			(int)CAL_TAG_Z_CM, (int)CAL_SECONDS);
	xil_printf("[CALIBRATION] Measuring raw distances...\r\n");

	XTime_GetTime(&start);
	do {
		for (i = 0; i < 3; ++i) {
			int distance;
			if (counts[i] >= CAL_MAX_SAMPLES) continue;
			distance = get_distance_from_anchor(bases[i], labels[i]);
			if (distance > 0) {
				calibration_samples[i][counts[i]++] = distance;
			}
		}
		++cycles;
		xil_printf("[CALIBRATION] Cycle %d: A1=%d A2=%d A3=%d\r\n",
				cycles, counts[0], counts[1], counts[2]);
		if (counts[0] >= CAL_MAX_SAMPLES &&
				counts[1] >= CAL_MAX_SAMPLES &&
				counts[2] >= CAL_MAX_SAMPLES) {
			xil_printf("[CALIBRATION] Collected %d samples from all anchors.\r\n",
					CAL_MAX_SAMPLES);
			break;
		}
		XTime_GetTime(&now);
	} while (cycles < CAL_MAX_CYCLES &&
			(now - start) < ((XTime)COUNTS_PER_SECOND * CAL_SECONDS));

	if (cycles >= CAL_MAX_CYCLES &&
			(counts[0] < CAL_MAX_SAMPLES ||
					counts[1] < CAL_MAX_SAMPLES ||
					counts[2] < CAL_MAX_SAMPLES)) {
		xil_printf("[CALIBRATION] Stopped at safety limit of %d cycles.\r\n",
				CAL_MAX_CYCLES);
	}

	for (i = 0; i < 3; ++i) {
		if (counts[i] < CAL_MIN_VALID) {
			xil_printf("[CALIBRATION] FAILED: A%d has %d valid readings; need %d.\r\n",
					i + 1, counts[i], CAL_MIN_VALID);
			return -1;
		}
	}

	for (i = 0; i < 3; ++i) {
		float dx = CAL_TAG_X_CM - xs[i];
		float dy = CAL_TAG_Y_CM - ys[i];
		float dz = CAL_TAG_Z_CM - zs[i];
		float expected = sqrtf(dx * dx + dy * dy + dz * dz);
		float measured = median_cm(calibration_samples[i], counts[i]);
		offsets[i] = expected - measured;
		xil_printf("[CALIBRATION] A%d n=%d expected=", i + 1, counts[i]);
		print_cm_1dp(expected);
		xil_printf(" cm median=");
		print_cm_1dp(measured);
		xil_printf(" cm offset=");
		print_cm_1dp(offsets[i]);
		xil_printf(" cm\r\n");
	}
	for (i = 0; i < 3; ++i) anchor_offset_cm[i] = offsets[i];
	xil_printf("[CALIBRATION] Complete. Move tag for normal ranging.\r\n");
	return 0;
}

/*
 * Solve horizontal position using A1-A3 and a known/fixed tag height.
 * With only three nearly coplanar anchors, a reliable 3D Z estimate is not
 * available. The known tag height is substituted into the sphere equations,
 * leaving a 2x2 system for X and Y.
 */
static int trilaterate_2d_fixed_z(
		float x1, float y1, float z1, float d1,
		float x2, float y2, float z2, float d2,
		float x3, float y3, float z3, float d3,
		float tag_z, Point3D *result)
{
	float a11 = 2.0f * (x2 - x1);
	float a12 = 2.0f * (y2 - y1);
	float a21 = 2.0f * (x3 - x1);
	float a22 = 2.0f * (y3 - y1);
	float b1 = (d1 * d1) - (d2 * d2)
									- (x1 * x1) + (x2 * x2)
									- (y1 * y1) + (y2 * y2)
									- 2.0f * tag_z * (z2 - z1)
									- (z1 * z1) + (z2 * z2);
	float b2 = (d1 * d1) - (d3 * d3)
									- (x1 * x1) + (x3 * x3)
									- (y1 * y1) + (y3 * y3)
									- 2.0f * tag_z * (z3 - z1)
									- (z1 * z1) + (z3 * z3);
	float det = (a11 * a22) - (a12 * a21);

	if (fabsf(det) < 0.0001f) {
		return -1;
	}

	result->x = ((b1 * a22) - (a12 * b2)) / det;
	result->y = ((a11 * b2) - (b1 * a21)) / det;
	result->z = tag_z;
	return 0;
}

/*
 * Robust weighted nonlinear least-squares solver for fixed-Z 2D positioning.
 * A3 is deliberately given less weight because it has shown the largest
 * amount of measurement instability in the recorded tests. The Huber factor
 * additionally reduces the effect of any anchor whose residual is unusually
 * large during a particular cycle.
 */
static int solve_position_weighted_nls(
		const float distances[3], Point3D *result)
{
	static const float ax[3] = {A1_X, A2_X, A3_X};
	static const float ay[3] = {A1_Y, A2_Y, A3_Y};
	static const float az[3] = {A1_Z, A2_Z, A3_Z};
	static const float base_weight[3] = {1.0f, 1.0f, 1.0f};
	float x = 0.0f;
	float y = 0.0f;
	int iteration;

	/* Use the previous filtered prediction when available. This keeps a bad
	 * A3 reading from becoming the starting point of the next solve. */
	if (position_filter_valid) {
		x = filtered_position.x + position_velocity.x * POSITION_DT_SEC;
		y = filtered_position.y + position_velocity.y * POSITION_DT_SEC;
	} else if (trilaterate_2d_fixed_z(
			ax[0], ay[0], az[0], distances[0],
			ax[1], ay[1], az[1], distances[1],
			ax[2], ay[2], az[2], distances[2],
			CAL_TAG_Z_CM, result) == 0) {
		x = result->x;
		y = result->y;
	} else {
		return -1;
	}

	for (iteration = 0; iteration < 6; ++iteration) {
		float h11 = 0.0f;
		float h12 = 0.0f;
		float h22 = 0.0f;
		float g1 = 0.0f;
		float g2 = 0.0f;
		int i;

		for (i = 0; i < 3; ++i) {
			float dx = x - ax[i];
			float dy = y - ay[i];
			float dz = CAL_TAG_Z_CM - az[i];
			float predicted = sqrtf(dx * dx + dy * dy + dz * dz);
			float residual;
			float jx;
			float jy;
			float weight;

			if (predicted < 0.001f) {
				return -1;
			}

			residual = predicted - distances[i];
			jx = dx / predicted;
			jy = dy / predicted;
			weight = base_weight[i];

			/* Huber loss: down-weight large residuals without discarding them. */
			if (fabsf(residual) > 15.0f) {
				weight *= 15.0f / fabsf(residual);
			}

			h11 += weight * jx * jx;
			h12 += weight * jx * jy;
			h22 += weight * jy * jy;
			g1 += weight * jx * residual;
			g2 += weight * jy * residual;
		}

		{
			float determinant = h11 * h22 - h12 * h12;
			float step_x;
			float step_y;

			if (fabsf(determinant) < 0.000001f) {
				return -1;
			}

			step_x = (-h22 * g1 + h12 * g2) / determinant;
			step_y = (h12 * g1 - h11 * g2) / determinant;

			/* Prevent one bad iteration from creating an enormous position step. */
			if (step_x > 50.0f) step_x = 50.0f;
			if (step_x < -50.0f) step_x = -50.0f;
			if (step_y > 50.0f) step_y = 50.0f;
			if (step_y < -50.0f) step_y = -50.0f;

			x += step_x;
			y += step_y;
			if (fabsf(step_x) + fabsf(step_y) < 0.01f) {
				break;
			}
		}
	}

	result->x = x;
	result->y = y;
	result->z = CAL_TAG_Z_CM;
	return 0;
}

static bool print_tag_position(int d1, int d2, int d3)
{
	Point3D tag_pos;
	Point3D filtered_tag_pos;
	float distances[3];
	float c1, c2, c3;

	if ((d1 < 0) || (d2 < 0) || (d3 < 0)) {
		xil_printf("[TAG POSITION] Not enough valid distance data\r\n");
		return false;
	}

	c1 = (float)d1 + anchor_offset_cm[0];
	c2 = (float)d2 + anchor_offset_cm[1];
	c3 = (float)d3 + anchor_offset_cm[2];

	if (c1 <= 0.0f || c2 <= 0.0f || c3 <= 0.0f) {
		xil_printf("[TAG POSITION] Invalid corrected distance\r\n");
		return false;
	}
	/*
	xil_printf("[CAL DIST] A1="); print_cm_1dp(c1);
	xil_printf(" A2="); print_cm_1dp(c2);
	xil_printf(" A3="); print_cm_1dp(c3);
	xil_printf(" cm\r\n");
	*/
	distances[0] = c1;
	distances[1] = c2;
	distances[2] = c3;
	dbg_c[0] = c1;
	dbg_c[1] = c2;
	dbg_c[2] = c3;

	if (solve_position_weighted_nls(distances, &tag_pos) != 0) {
		xil_printf("[TAG POSITION] ERROR: weighted nonlinear solve failed\r\n");
		return false;
	}
	/*
	xil_printf("[SOLVER RAW] X=%d cm, Y=%d cm\r\n",
			(int)tag_pos.x, (int)tag_pos.y);
	*/
	dbg_raw_x = tag_pos.x;
	dbg_raw_y = tag_pos.y;
	(void)filter_position(&tag_pos, &filtered_tag_pos);
	dbg_x = filtered_tag_pos.x;
	dbg_y = filtered_tag_pos.y;
	dbg_valid = 1;
	tag_pos = filtered_tag_pos;
	/*
	xil_printf("[TAG POSITION] X=%d cm, Y=%d cm, Z=%d cm\r\n",
			(int)tag_pos.x, (int)tag_pos.y, (int)tag_pos.z);

	if (tag_pos.x > 60.0f) {
		xil_printf("[LEFT/RIGHT] Tag is to the RIGHT\r\n");
	} else if (tag_pos.x < -60.0f) {
		xil_printf("[LEFT/RIGHT] Tag is to the LEFT\r\n");
	} else {
		xil_printf("[LEFT/RIGHT] Tag is CENTERED\r\n");
	}

	if (tag_pos.y > A1_Y) {
		xil_printf("[FRONT/BACK] Tag is in FRONT\r\n");
	} else if (tag_pos.y < 0.0f) {
		xil_printf("[FRONT/BACK] Tag is BEHIND\r\n");
	} else {
		xil_printf("[FRONT/BACK] Tag is near the center area\r\n");
	}

	xil_printf("[HEIGHT] Z is fixed at %d cm for 2D positioning\r\n",
			(int)CAL_TAG_Z_CM);
	*/

	/* Raw single-cycle classification, then debounce: the confirmed side only
	 * changes after SIDE_CONFIRM_COUNT identical raw readings in a row.
	 * Invalid cycles return above and never count as a vote. */
	{
		UserSide raw_side;

		if (tag_pos.x > 60.0f) {
			raw_side = USER_RIGHT;      /* Tag is to the RIGHT */
		} else if (tag_pos.x < -60.0f) {
			raw_side = USER_LEFT;       /* Tag is to the LEFT */
		} else {
			raw_side = USER_CENTER;     /* Tag is CENTERED */
		}

		raw_user_side = raw_side;
		user_side = debounce_side(raw_side);
	}
	tag_pos_valid = true;
	bool inside = isWithinStopRadius(tag_pos);
	/*
	if (inside) {
		xil_printf("[UWB] Tag is within %d cm circle\r\n", (int)STOP_RADIUS_CM);
	} else {
		xil_printf("[UWB] Tag is outside %d cm circle\r\n", (int)STOP_RADIUS_CM);
	}
	*/
	return inside;
}

void UART_Init(void)
{
	XUartPs_Config *Config;

	Config = XUartPs_LookupConfig(
			XPAR_PS7_UART_1_DEVICE_ID
	);

	if (Config == NULL) {
		return;
	}

	XUartPs_CfgInitialize(
			&Uart,
			Config,
			Config->BaseAddress
	);

	XUartPs_SetBaudRate(&Uart, 115200);
}



/* 4096 bytes per buffer: holds ~2 s of samples so the buffers survive the
 * ~0.65 s blocking UWB ranging cycle in the main loop without dropping. */
#define BUFFER_SIZE 4096
#define LOG_LINE_HEADROOM 128   /* max bytes one log line can use */

static FATFS fatfs;
static FIL fil;
static char double_buffer[2][BUFFER_SIZE];
static volatile int active_buf = 0;         // Buffer currently owned by the ISR (0 or 1)
static volatile int buf_offset = 0;         // Current write index in active_buf
static volatile int buf_ready_to_flush = -1; // -1 = none, 0 or 1 = ready for main()
static volatile int flush_len = 0;          // Exact byte count to write

// INITIALIZE LOG
int init_continuous_logger(const char* filename) {
    FRESULT res;

    // MOUNT
    res = f_mount(&fatfs, "0:/", 1);
    if (res != FR_OK) {
        xil_printf("ERROR: f_mount failed (%d)\r\n", res);
        return -1;
    }

    // OPEN OR CREATE
    res = f_open(&fil, filename, FA_OPEN_ALWAYS | FA_WRITE);
    if (res != FR_OK) {
        xil_printf("ERROR: f_open failed (%d)\r\n", res);
        return -1;
    }

    // MOVE CURSOR FOR APPEND
    res = f_lseek(&fil, f_size(&fil));
    if (res != FR_OK) {
        xil_printf("ERROR: f_lseek failed (%d)\r\n", res);
        return -1;
    }

    return 0;
}

/* Columns: timestamp accel_pitch filtered_pitch*1024 velocity speed
 *          confirmed_side raw_side
 * side: -1 = no UWB fix yet, 0 = CENTER, 1 = LEFT, 2 = RIGHT */
void isr_log_values(int64_t c1, int c2, int c3, int c4, int c5, int c6, int c7) {
	// Check if the current buffer is nearly full
	if (buf_offset >= (BUFFER_SIZE - LOG_LINE_HEADROOM)) {
		// Only swap if main() has finished writing the previous buffer
		if (buf_ready_to_flush == -1) {
			flush_len = buf_offset;
			buf_ready_to_flush = active_buf; // Hand off full buffer to main()
			active_buf ^= 1;                 // Switch ISR to the other buffer (0 <-> 1)
			buf_offset = 0;
		} else {
			// SD card stalled; drop sample to protect ISR timing
			return;
		}
	}

	// Format text into the active RAM buffer
	buf_offset += sprintf(&double_buffer[active_buf][buf_offset],
						  "%lld %d %d %d %d %d %d\r\n", c1, c2, c3, c4, c5, c6, c7);
}

void main_process_sd_logger(void) {
    int target_buf = buf_ready_to_flush;

    if (target_buf != -1) {
        UINT bytes_written;

        // Safely write and sync the completed buffer outside the ISR
        f_write(&fil, double_buffer[target_buf], flush_len, &bytes_written);
        f_sync(&fil);

        // Mark buffer free so the ISR can swap back to it later
        buf_ready_to_flush = -1;
    }
}




/* ---- Separate UWB log: one line per ranging cycle (~0.65 s) ----
 * Written from main only (never the ISR), so it can use sprintf/f_write freely.
 * Columns:
 *   timestamp  valid  d1 d2 d3  f1 f2 f3  c1 c2 c3  rawx rawy  x y  inside  raw_side side
 * timestamp: same XTime counter as the balance log, so the two files line up.
 * valid:     1 = position solved this cycle, 0 = a reading was missing (coords are 0)
 * d1..d3:    raw distances from the anchors in cm (-1 = no reply)
 * f1..f3:    3-sample rolling median of d1..d3 (cm, -1 if invalid)
 * c1..c3:    median + calibration offset, in tenths of cm (what the solver used)
 * rawx rawy: solver output before the alpha-beta filter, tenths of cm
 * x y:       filtered position, tenths of cm
 * inside:    1 = inside the stop circle
 * raw_side / side: 0=CENTER 1=LEFT 2=RIGHT (single reading / debounced)
 */
static FIL uwb_fil;
static bool uwb_log_ok = false;

static int to_tenths(float v)
{
	return (int)(v * 10.0f + (v >= 0.0f ? 0.5f : -0.5f));
}

int init_uwb_logger(const char *filename)
{
	FRESULT res;
	UINT bw;
	static const char header[] =
			"# ts valid d1 d2 d3 f1 f2 f3 c1 c2 c3 rawx rawy x y inside raw_side side\r\n";

	res = f_open(&uwb_fil, filename, FA_OPEN_ALWAYS | FA_WRITE);
	if (res != FR_OK) {
		xil_printf("ERROR: UWB log f_open failed (%d)\r\n", res);
		return -1;
	}
	res = f_lseek(&uwb_fil, f_size(&uwb_fil));
	if (res != FR_OK) {
		xil_printf("ERROR: UWB log f_lseek failed (%d)\r\n", res);
		return -1;
	}
	if (f_size(&uwb_fil) == 0) {
		f_write(&uwb_fil, header, sizeof(header) - 1, &bw);
		f_sync(&uwb_fil);
	}
	uwb_log_ok = true;
	return 0;
}

static void log_uwb_cycle(int d1, int d2, int d3,
		int f1, int f2, int f3, bool inside)
{
	char line[256];
	UINT bw;
	XTime ts;
	int n;

	if (!uwb_log_ok) {
		return;
	}

	XTime_GetTime(&ts);

	n = sprintf(line,
			"%lld %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\r\n",
			(long long)ts, dbg_valid,
			d1, d2, d3,
			f1, f2, f3,
			dbg_valid ? to_tenths(dbg_c[0]) : 0,
			dbg_valid ? to_tenths(dbg_c[1]) : 0,
			dbg_valid ? to_tenths(dbg_c[2]) : 0,
			dbg_valid ? to_tenths(dbg_raw_x) : 0,
			dbg_valid ? to_tenths(dbg_raw_y) : 0,
			dbg_valid ? to_tenths(dbg_x) : 0,
			dbg_valid ? to_tenths(dbg_y) : 0,
			inside ? 1 : 0,
			tag_pos_valid ? (int)raw_user_side : -1,
			tag_pos_valid ? (int)user_side : -1);

	f_write(&uwb_fil, line, (UINT)n, &bw);
	f_sync(&uwb_fil);
}

static float filtered_pitch = 0;
static const float alpha = 0.95;

/*
 * Motor 142 send positive speed to go forward
 * Motor 141 send negative speed to go forward
 *
 */

/*
void turnTest(CAN_Message *motor141, CAN_Message *motor142)
{
	xil_printf("Turn left test: 141=%d 142=%d for %d s\r\n",
			TURN_TEST_SPEED_141_LEFT, TURN_TEST_SPEED_142_LEFT, TURN_TEST_SECONDS);

	CAN_SendVelocityFast(motor141, TURN_SPEED_BACK);
	CAN_SendVelocityFast(motor142, TURN_SPEED_LOWER_BACK);

	usleep(500000);


	CAN_SendVelocityFast(motor141, 0);
	CAN_SendVelocityFast(motor142, 0);
	xil_printf("Turn test done, motors stopped\r\n");
}
*/
#define BALANCE_PERIOD_MS 25   /* balance runs every 100 ms */

void CAN_ReadReg_Fixed(PmodCAN *InstancePtr,
		u8 reg,
		u8 *data,
		u32 nData)
{
	u8 buf[16] = {0};

	if (nData > 14) {
		return;
	}

	buf[0] = CAN_READ_REG_CMD;
	buf[1] = reg;

	XSpi_Transfer(&InstancePtr->CANSpi,
			buf,
			buf,
			nData + 2);

	for (u32 i = 0; i < nData; i++) {
		data[i] = buf[i + 2];
	}
}

void PrintMessage(const char *name, CAN_Message *message)
{
	xil_printf(
			"%s: ID=0x%03X DLC=%d data=",
			name,
			message->id,
			message->dlc
	);

	for (int i = 0; i < message->dlc; i++) {
		xil_printf("0x%02X ", message->data[i]);
	}

	xil_printf("\r\n");
}

void PrintCANStatus(void)
{
	u8 txb0ctrl = 0;
	u8 canintf = 0;
	u8 eflg = 0;
	u8 tec = 0;
	u8 rec = 0;

	CAN_ReadReg_Fixed(&myCAN, 0x30, &txb0ctrl, 1);
	CAN_ReadReg_Fixed(&myCAN, 0x2C, &canintf, 1);
	CAN_ReadReg_Fixed(&myCAN, 0x2D, &eflg, 1);
	CAN_ReadReg_Fixed(&myCAN, 0x1C, &tec, 1);
	CAN_ReadReg_Fixed(&myCAN, 0x1D, &rec, 1);

	xil_printf(
			"TXB0CTRL=0x%02X CANINTF=0x%02X "
			"EFLG=0x%02X TEC=%d REC=%d\r\n",
			txb0ctrl,
			canintf,
			eflg,
			tec,
			rec
	);
}

void SendMotorMessageInit(CAN_Message *message,
		const char *description)
{
	PrintMessage(description, message);

	CAN_SendMessage(
			&myCAN,
			*message,
			CAN_Tx0
	);

	usleep(500000);

	PrintCANStatus();
}
static int CAN_WaitTxReady(void)
{
	u8 txb0ctrl = 0;

	for (int i = 0; i < 1000; i++) {
		CAN_ReadReg_Fixed(&myCAN, 0x30, &txb0ctrl, 1);

		if ((txb0ctrl & 0x08) == 0) {
			return 1; // buffer free
		}
	}

	return 0; // timed out; caller decides whether to send anyway
}
void BuildSpeedCommand(u8 *data, int32_t speed_centidps)
{
	//speed_centidps = speed_centidps / 10;
	data[0] = 0xA2;
	data[1] = 0x00;
	data[2] = 0x00;
	data[3] = 0x00;
	data[4] = (u8)( speed_centidps        & 0xFF);
	data[5] = (u8)((speed_centidps >> 8)  & 0xFF);
	data[6] = (u8)((speed_centidps >> 16) & 0xFF);
	data[7] = (u8)((speed_centidps >> 24) & 0xFF);
}

void CAN_SendVelocityFast(CAN_Message *message, int32_t speed_centidps)
{
	if (!CAN_WaitTxReady()) {
		/* TX busy: send anyway (no printing inside ISR) */
	}

	BuildSpeedCommand(message->data, speed_centidps);

	CAN_SendMessage(
			&myCAN,
			*message,
			CAN_Tx0
	);
}


void PID_WriteAngle(float pitch_deg)
{
	int32_t angle_fixed = (int32_t)(pitch_deg);

	Xil_Out32(PID_ANGLE, (uint32_t)angle_fixed);
}

int PID_ReadVelocity(int32_t *velocity)
{

	uint32_t new_velocity = Xil_In32(PID_NEW_VELOCITY) & 0x1;
	//u32 debug_angle = Xil_In32(PID_DEBUG_ANGLE);
	/*
	xil_printf("PID Debug Angle: %d\n",
			(unsigned long)debug_angle);
	xil_printf("Kp: %u\r\n", Xil_In32(PID_DEBUG_KP) & 0xFFF);
	xil_printf("Kd: %u\r\n", Xil_In32(PID_DEBUG_KD) & 0xFFF);
	xil_printf("Ki: %u\r\n", Xil_In32(PID_DEBUG_KI) & 0xFFF);
	*/
	if (new_velocity != 1) {
		/* no printing inside ISR */
		*velocity = (int32_t)Xil_In32(PID_VELOCITY);

		/* no printing inside ISR */
		Xil_Out32(PID_BASE  + 0x08, 0x0);   // readyToRead = 0
		return 0;   // No new velocity, don't send CAN
	}
	*velocity = (int32_t)Xil_In32(PID_VELOCITY);
	Xil_Out32(PID_BASE  + 0x08, 0x0);   // readyToRead = 0
	return 1;
}


int ClampAndCheckVelocity(int32_t velocity_dps, float *speed_centidps)
{
	/*
	if (fabsf(velocity_dps) > MAX_DPS) {

		return 0;
	}
	 */
	*speed_centidps = velocity_dps/1024;
	return 1;
}

uint64_t get_timestamp_ns(void)
{
	XTime tsf;
	XTime_GetTime(&tsf);
	return (tsf * 1000000000ULL) / COUNTS_PER_SECOND;
}

#define TURN_SPEED          150000
#define TURN_SPEED_LOWER     20000
#define TURN_DURATION_US     25000

static volatile bool    turning = false;
static volatile int32_t turn_cmd_141 = 0;
static volatile int32_t turn_cmd_142 = 0;

void turnTowardUser(UserSide side)
{
	if (side == USER_LEFT) {
		turn_cmd_141 = -TURN_SPEED;
		turn_cmd_142 = -TURN_SPEED_LOWER;
	} else if (side == USER_RIGHT) {
		turn_cmd_141 =  TURN_SPEED_LOWER;
		turn_cmd_142 =  TURN_SPEED;
	} else {
		return;
	}

	turning = true;
	usleep(TURN_DURATION_US);
	turning = false;
}

void balanceCheck(
		XIicPs *Iic,
		int16_t accel[3],
		int16_t gyro[3],
		int16_t ax_off,
		int16_t ay_off,
		int16_t az_off,
		int16_t gx_off,
		int16_t gy_off,
		int16_t gz_off,
		CAN_Message *motor141,
		CAN_Message *motor142
) {

	ReadSensor(Iic, accel, gyro);

	int ax = accel[0] - ax_off;
	int ay = accel[1] - ay_off;
	int az = accel[2] - az_off;
	int gx = gyro[0] - gx_off;
	int gy = gyro[1] - gy_off;
	int gz = gyro[2] - gz_off;

	/*
	 * Accel pitch formula is currently set, so that going towards the nose of the robot is positive.
	 * Going opposite direction of the nose of the robot is negative.
	 */
	float accel_pitch = -atan2f(ax, sqrtf(ay * ay + az * az)) * DEG_PER_RAD;
	filtered_pitch = alpha * (filtered_pitch + gy/131 * BALANCE_PERIOD_MS / 1000.0)
			+ (1.0 - alpha) * accel_pitch;

	// IF TURNING
	if (turning) {
			/* Raw hardcoded turn speeds replace the balance output. */
			CAN_SendVelocityFast(motor141, turn_cmd_141);
			CAN_SendVelocityFast(motor142, turn_cmd_142);
			return;
	}
	PID_WriteAngle(filtered_pitch * 1024);
	XTime now;
	XTime_GetTime(&now);
	Xil_Out32(PID_TIME, (u32)now);
	Xil_Out32(PID_BASE  + 0x08, 0x1);   // readyToRead = 1
	int32_t velocity = 0;

	if (PID_ReadVelocity(&velocity)) {
		float speed_centidps = 0;

		if (ClampAndCheckVelocity(velocity, &speed_centidps)) {

			speed_centidps *= (powf(1.5, fabs(filtered_pitch)) - 1); // POWER FUNCTION HERE

			float speed_inverted = 0 - speed_centidps;

//			xil_printf("Motor 141 speed is: %d\n", speed_centidps);
//			xil_printf("Motor 142 speed is: %d\n", speed_inverted);

			CAN_SendVelocityFast(motor141, speed_centidps);
			CAN_SendVelocityFast(motor142, speed_inverted);

//			xil_printf(
//					"RAW ax=%d ay=%d az=%d accel_pitch=%d filtered_accel_pitch=%d\n",
//					ax, ay, az, (int)accel_pitch, (int)filtered_pitch
//			);

			/* -1 = no UWB fix yet; otherwise 0=CENTER, 1=LEFT, 2=RIGHT */
			int uwb_dir     = tag_pos_valid ? (int)user_side     : -1;
			int uwb_dir_raw = tag_pos_valid ? (int)raw_user_side : -1;

			isr_log_values((int64_t)now, (int)accel_pitch, (int)(filtered_pitch*1024),
					(int)velocity, (int)speed_centidps, uwb_dir, uwb_dir_raw);
		}
	}
	//sleep(1);
	//usleep(4000);
}

void uwbCheck(CAN_Message *motor141, CAN_Message *motor142)
{
	int d1, d2, d3;
	int f1, f2, f3;

	const u8 testSpeedCommand[8] = {
			0xA2, 0x00, 0x00, 0x00,
			0x30, 0x2A, 0x00, 0x03
	};

	const u8 stopCommand[8] = {
			0xA2, 0x00, 0x00, 0x00,
			0x00, 0x00, 0x00, 0x00
	};

	//xil_printf("\r\n========== New Ranging Cycle ==========\r\n");

	d1 = get_distance_from_anchor(UWB1_BASE, "ANCHOR1");
	//usleep(300000);

	d2 = get_distance_from_anchor(UWB2_BASE, "ANCHOR2");
	//usleep(300000);

	d3 = get_distance_from_anchor(UWB3_BASE, "ANCHOR3");

	/*
	xil_printf("Summary RAW: A1=%d A2=%d A3=%d\r\n",
			d1, d2, d3);
			*/

	/* Filter each anchor independently before calibration correction and
	 * trilateration. This prevents one bad UWB reading from moving the
	 * calculated position sharply. */
	f1 = tracking_median_cm(0, d1);
	f2 = tracking_median_cm(1, d2);
	f3 = tracking_median_cm(2, d3);
	dbg_valid = 0;   /* set to 1 by print_tag_position if it solves */

	if (f1 < 0 || f2 < 0 || f3 < 0) {
		log_uwb_cycle(d1, d2, d3, f1, f2, f3, false);   /* log dropouts too */
		/*
		xil_printf("Summary MEDIAN(%d): invalid reading\r\n",
				TRACK_MEDIAN_WINDOW);
				*/
		return;
	}
	/*
	xil_printf("Summary MEDIAN(%d): A1=%d A2=%d A3=%d\r\n",
			TRACK_MEDIAN_WINDOW, f1, f2, f3);
	*/
	/* Calculate horizontal position using filtered A1-A3 distances. */
	bool insideCircle = print_tag_position(f1, f2, f3);
	log_uwb_cycle(d1, d2, d3, f1, f2, f3, insideCircle);
	if (tag_pos_valid && !insideCircle) {
			/* user_side is the debounced direction (3 identical readings). */
			//turnTowardUser(user_side);
		}

}


typedef struct {
	XIicPs *iic;
	int16_t *accel;
	int16_t *gyro;
	int16_t ax_off, ay_off, az_off;
	int16_t gx_off, gy_off, gz_off;
	CAN_Message *m141;
	CAN_Message *m142;
} BalanceCtx;

static XScuTimer Timer;
static XScuGic   Gic;
static BalanceCtx ctx;
static volatile u32 isr_max_us = 0;   /* longest ISR run; must stay < BALANCE_PERIOD_MS */

/* Runs every BALANCE_PERIOD_MS milliseconds, called by the timer interrupt (not by main). */
static void BalanceISR(void *arg)
{
	XScuTimer *t = (XScuTimer *)arg;
	XTime s, e;
	u32 us;

	if (!XScuTimer_IsExpired(t)) {
		return;
	}
	XScuTimer_ClearInterruptStatus(t);

	XTime_GetTime(&s);
	balanceCheck(ctx.iic, ctx.accel, ctx.gyro,
			ctx.ax_off, ctx.ay_off, ctx.az_off,
			ctx.gx_off, ctx.gy_off, ctx.gz_off,
			ctx.m141, ctx.m142);
	XTime_GetTime(&e);

	us = (u32)(((e - s) * 1000000ULL) / COUNTS_PER_SECOND);
	if (us > isr_max_us) {
		isr_max_us = us;
	}
}

static int start_balance_timer(u32 period_ms)
{
	XScuTimer_Config *tc = XScuTimer_LookupConfig(XPAR_SCUTIMER_DEVICE_ID);
	XScuGic_Config   *gc = XScuGic_LookupConfig(XPAR_SCUGIC_SINGLE_DEVICE_ID);

	if (tc == NULL || gc == NULL) {
		return XST_FAILURE;
	}
	XScuTimer_CfgInitialize(&Timer, tc, tc->BaseAddr);
	XScuGic_CfgInitialize(&Gic, gc, gc->CpuBaseAddress);

	Xil_ExceptionInit();
	Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
			(Xil_ExceptionHandler)XScuGic_InterruptHandler, &Gic);
	XScuGic_Connect(&Gic, XPAR_SCUTIMER_INTR,
			(Xil_ExceptionHandler)BalanceISR, &Timer);
	XScuGic_Enable(&Gic, XPAR_SCUTIMER_INTR);

	/* Private timer runs at the same clock as COUNTS_PER_SECOND. */
	XScuTimer_LoadTimer(&Timer, (COUNTS_PER_SECOND / 1000U) * period_ms - 1U);
	XScuTimer_EnableAutoReload(&Timer);
	XScuTimer_EnableInterrupt(&Timer);
	Xil_ExceptionEnable();
	XScuTimer_Start(&Timer);
	return XST_SUCCESS;
}


int main(void)
{
	init_platform();
	UART_Init();

	XIicPs Iic;
	xil_printf("\r\nMPU6050 + PID + CAN balance loop starting...\r\n");

	if (IicInit(&Iic) != XST_SUCCESS)
		return -1;

	xil_printf("I2C OK\r\n");

	if (MPU6050_Config(&Iic) != XST_SUCCESS)
		return -1;

	xil_printf("MPU configured\r\n");

	if (init_continuous_logger("0:/data.txt") != 0) {
		return -1;
	}

	int16_t accel[3];
	int16_t gyro[3];

	int16_t ax_off = 0, ay_off = 0, az_off = 0;
	int16_t gx_off = 0, gy_off = 0, gz_off = 0;

	/* Optional: a failed UWB log does not stop the robot. */
	(void)init_uwb_logger("0:/uwb.txt");

	CalibrateAccel(&Iic, &ax_off, &ay_off, &az_off);
	CalibrateGyro(&Iic, &gx_off, &gy_off, &gz_off);


	int status;

	status = reset_all_uwb_modules();

	if (status != XST_SUCCESS) {
		xil_printf("UWB reset GPIO initialization failed\r\n");
		return XST_FAILURE;
	}

	xil_printf("All UWB modules reset successfully\r\n");

	xil_printf("\r\n========================================\r\n");
	xil_printf("Zybo Three-Anchor RYUW122 2D Position\r\n");
	xil_printf("Target tag: %s\r\n", UWB_TAG_ADDR);
	xil_printf("A1=(%d,%d,%d) cm\r\n", (int)A1_X, (int)A1_Y, (int)A1_Z);
	xil_printf("A2=(%d,%d,%d) cm\r\n", (int)A2_X, (int)A2_Y, (int)A2_Z);
	xil_printf("A3=(%d,%d,%d) cm\r\n", (int)A3_X, (int)A3_Y, (int)A3_Z);
	xil_printf("Position mode: fixed Z=%d cm\r\n", (int)CAL_TAG_Z_CM);
	xil_printf("========================================\r\n");

	configure_anchor(UWB1_BASE, "ANCHOR1", 1);
	configure_anchor(UWB2_BASE, "ANCHOR2", 2);
	configure_anchor(UWB3_BASE, "ANCHOR3", 3);

	// Startup UWB calibration happens before CAN motor initialization.
	if (calibrate_anchors() != 0) {
		xil_printf("[CALIBRATION] Aborted. Check tag position and anchors.\r\n");
		cleanup_platform();
		return -1;
	}


	//float pitch = 0.0f;
	//float pitch_rate = 0.0f;
	CAN_begin(
			&myCAN,
			XPAR_PMODCAN_0_AXI_LITE_GPIO_BASEADDR,
			XPAR_PMODCAN_0_AXI_LITE_SPI_BASEADDR
	);
	xil_printf("Before CAN_Configure\r\n");
	CAN_Configure(
			&myCAN,
			CAN_ModeNormalOperation
	);
	xil_printf("After CAN_Configure\r\n");
	xil_printf("Before CAN_ModifyReg config mode\r\n");
	CAN_ModifyReg(
			&myCAN,
			CAN_CANCTRL_REG_ADDR,
			CAN_CAN_CANCTRL_MODE_MASK,
			CAN_ModeConfiguration
	);
	xil_printf("After CAN_ModifyReg config mode\r\n");
	u8 CNF_1Mbps[3] = {
			0x82,
			0xD9,
			0x00
	};

	for (volatile int i = 0; i < 100000; i++);

	CAN_WriteReg(
			&myCAN,
			CAN_CNF3_REG_ADDR,
			CNF_1Mbps,
			3
	);

	CAN_ModifyReg(
			&myCAN,
			CAN_CANCTRL_REG_ADDR,
			CAN_CAN_CANCTRL_MODE_MASK,
			CAN_ModeNormalOperation
	);
	u8 canstat = 0;
	CAN_ReadReg_Fixed(&myCAN, 0x0E, &canstat, 1);

	xil_printf(
			"CANSTAT=0x%02X, expected normal mode 0x00\r\n",
			canstat
	);

	const u8 initializeCommand[8] = {
			0x31, 0x00, 0x55, 0x19, 0x55, 0x19, 0x55, 0x19
	};

	CAN_Message motor141 = {0};
	CAN_Message motor142 = {0};

	motor141.id = 0x141;
	motor141.eid = 0;
	motor141.ide = 0;
	motor141.rtr = 0;
	motor141.dlc = 8;

	motor142.id = 0x142;
	motor142.eid = 0;
	motor142.ide = 0;
	motor142.rtr = 0;
	motor142.dlc = 8;

	xil_printf("Waiting for motor startup...\r\n");
	sleep(5);


	memcpy(motor141.data, initializeCommand, sizeof(initializeCommand));
	SendMotorMessageInit(&motor141, "Initialize motor 0x141");

	memcpy(motor142.data, initializeCommand, sizeof(initializeCommand));
	SendMotorMessageInit(&motor142, "Initialize motor 0x142");

	xil_printf("Waiting after initialization...\r\n");
	sleep(1);

	//xil_printf("Testing New angle and output velocity...\r\n");

	//Xil_Out32(PID_ANGLE, 100);

	xil_printf("Readback = %lu\r\n",
			(unsigned long)Xil_In32(PID_ANGLE));
	xil_printf("delay 25ms, with offset, with filter\r\n");

	Xil_Out32(PID_TARGET, (int32_t)(PITCH_SETPOINT));
	Xil_Out32(PID_CONTROL, 0x02);
	Xil_Out32(PID_CONTROL, 0x00);


	//return 0;

	/* Start normal UWB tracking with empty median windows. */
	reset_tracking_filters();
	reset_position_filter();
	reset_side_debounce();

	/* Balance now runs from the timer interrupt. Main only does UWB. */
	ctx.iic = &Iic;
	ctx.accel = accel;
	ctx.gyro = gyro;
	ctx.ax_off = ax_off;
	ctx.ay_off = ay_off;
	ctx.az_off = az_off;
	ctx.gx_off = gx_off;
	ctx.gy_off = gy_off;
	ctx.gz_off = gz_off;
	ctx.m141 = &motor141;
	ctx.m142 = &motor142;

	if (start_balance_timer(BALANCE_PERIOD_MS) != XST_SUCCESS) {
		xil_printf("Balance timer setup failed\r\n");
		return XST_FAILURE;
	}

	while (1) {
		uwbCheck(&motor141, &motor142);
//		xil_printf("ISR max time: %u us\r\n", isr_max_us);
		main_process_sd_logger();
	}


	//turnTest(&motor141, &motor142);

	cleanup_platform();
	return 0;
}
