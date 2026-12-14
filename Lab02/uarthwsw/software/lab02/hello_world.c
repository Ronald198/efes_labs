/*
 * "Hello World" example.
 *
 * This example prints 'Hello from Nios II' to the STDOUT stream. It runs on
 * the Nios II 'standard', 'full_featured', 'fast', and 'low_cost' example
 * designs. It runs with or without the MicroC/OS-II RTOS and requires a STDOUT
 * device in your system's hardware.
 * The memory footprint of this hosted application is ~69 kbytes by default
 * using the standard reference design.
 *
 * For a reduced footprint version of this template, and an explanation of how
 * to reduce the memory footprint for a given application, see the
 * "small_hello_world" template.
 *
 */
#include "system.h"
#include "altera_avalon_pio_regs.h"
#include "sys/alt_timestamp.h"
#include <stdio.h>

#define PROJECT5

#ifdef PROJECT1
int main()
{
  printf("Ciao lab 02!\n");

  return 0;
}
#endif

#ifdef PROJECT2
int main()
{
	alt_timestamp_start();

	for(;;) {
		IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 2);
		while (alt_timestamp() < 1000);
		IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);
		while (alt_timestamp() < 1000);
	}

	return 0;
}
#endif

#ifdef PROJECT4
int main()
{
	int baud_rate = 300;

	// Calculate timing constants using the timer frequency
	int ticks_per_second = alt_timestamp_freq();
	int ticks_per_bit = ticks_per_second / baud_rate;
	int ticks_per_half_bit = ticks_per_bit / 2;

	for (;;) {
		unsigned char rx_byte = 0;

		// We wait for START bit (falling edge)
		while ((IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01) == 1) {
			// Do nothing, idle state
		}

		// Start timer
		alt_timestamp_start();

		// Verify START bit (sample at 0.5 bit time)
		int target_ticks = ticks_per_half_bit;
		while (alt_timestamp() < target_ticks);

		if ((IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01) != 0) {
			printf("Error: False START bit detected.\n");
			continue; // Frame invalid, return to idle
		}

		// Read 8 data bits (sample at 1.5, 2.5, ..., 8.5 bit times)
		for (int i = 0; i < 8; i++) {
			target_ticks += ticks_per_bit;
			while (alt_timestamp() < target_ticks);

			int current_bit = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01;
			rx_byte |= (current_bit << i);
		}

		// Verify STOP bit (sample at 9.5 bit times)
		target_ticks += ticks_per_bit;
		while (alt_timestamp() < target_ticks);

		if ((IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01) == 0) {
			printf("Error: STOP bit not high (Framing error).\n");
		} else {
			// 5. Print result outside of the decoding loop
			printf("  Received byte: 0x%02X ('%c')\n", rx_byte, rx_byte);
		}
	}
}
#endif

#ifdef PROJECT5
int main()
{
	int baud_rate = 24000;

	// Calculate timing constants using the timer frequency
	int ticks_per_second = alt_timestamp_freq();
	int ticks_per_bit = ticks_per_second / baud_rate;
	int ticks_per_half_bit = ticks_per_bit / 2;

	for (;;) {
		unsigned char rx_byte = 0;

		// We wait for START bit (falling edge)
		while ((IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01) == 1) {
			// Do nothing, idle state
		}

		// Start timer
		alt_timestamp_start();

		// Verify START bit (sample at 0.5 bit time)
		int target_ticks = ticks_per_half_bit;
		while (alt_timestamp() < target_ticks);

		if ((IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01) != 0) {
			printf("Error: False START bit detected.\n");
			continue; // Frame invalid, return to idle
		}

		// Read 8 data bits (sample at 1.5, 2.5, ..., 8.5 bit times)
		for (int i = 0; i < 8; i++) {
			target_ticks += ticks_per_bit;
			while (alt_timestamp() < target_ticks);

			int current_bit = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01;
			rx_byte |= (current_bit << i);
		}

		// Verify STOP bit (sample at 9.5 bit times)
		target_ticks += ticks_per_bit;
		while (alt_timestamp() < target_ticks);

		if ((IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01) == 0) {
			printf("Error: STOP bit not high (Framing error).\n");
		} else {
			// 5. Print result outside of the decoding loop
			printf("  Received byte: 0x%02X ('%c')\n", rx_byte, rx_byte);
		}
	}
}
#endif
