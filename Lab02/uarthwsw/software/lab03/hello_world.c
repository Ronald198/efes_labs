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

#include <stdio.h>
#include "system.h"
#include "sys/alt_timestamp.h"
#include "altera_avalon_pio_regs.h"
#include "altera_avalon_uart_regs.h"
#include <string.h>

#define PROJECT4

#ifdef PROJECT1
int main()
{
	alt_u16  txdata = IORD_ALTERA_AVALON_UART_TXDATA(UART_0_BASE);

	alt_u16  rxdata = IORD_ALTERA_AVALON_UART_RXDATA(UART_0_BASE);
	alt_u16  status = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);
	alt_u16  control = IORD_ALTERA_AVALON_UART_CONTROL(UART_0_BASE);
	alt_u16  divisor = IORD_ALTERA_AVALON_UART_DIVISOR(UART_0_BASE);

	printf("TXDATA: %lu\n", (unsigned long)txdata);
	printf("RXDATA: %lu\n", (unsigned long)rxdata);
	printf("STATUS: %lu\n", (unsigned long)status);
	printf("CONTROL: %lu\n", (unsigned long)control);
	printf("DIVISOR: %lu\n", (unsigned long)divisor);

	return 0;
}
#endif

#ifdef PROJECT2
int main()
{
	IOWR_ALTERA_AVALON_UART_DIVISOR(UART_0_BASE, 20833);

	alt_u16  divisor = IORD_ALTERA_AVALON_UART_DIVISOR(UART_0_BASE);
	printf("DIVISOR: %lu\n", (unsigned long)divisor);
}
#endif

#ifdef PROJECT3_1
int main()
{
	IOWR_ALTERA_AVALON_UART_DIVISOR(UART_0_BASE, 20833);

	// A = 65 = 0b0100 0001
	// B = 66 = 0b0100 0010
	// U = 85 = 0b1010 0101
	// V = 86 = 0b1010 0110
	// W = 87 = 0b1010 0111
	char char_to_send = 'W';

	alt_u16  status_before = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);

	printf("sending character: %c, %d\n", char_to_send, char_to_send);
	IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, char_to_send);

	alt_u16  status_after = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);

	int freq = alt_timestamp_freq();

	printf("Frequency: %d\n", freq);
	printf("STATUS BEFORE: %lu\n", (unsigned long)status_before);
	printf("STATUS AFTER: %lu\n", (unsigned long)status_after);

}
#endif

#ifdef PROJECT3_2
int main()
{
	IOWR_ALTERA_AVALON_UART_DIVISOR(UART_0_BASE, 20833);

	// A = 65 = 0b0100 0001
	// B = 66 = 0b0100 0010
	// U = 85 = 0b1010 0101
	// V = 86 = 0b1010 0110
	// W = 87 = 0b1010 0111
	char char_to_send1 = 'A';
	char char_to_send2 = 'W';

	alt_u16  status_before = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);

	printf("Sending character1: %c, %d\n", char_to_send1, char_to_send1);
	printf("Sending character2: %c, %d\n", char_to_send2, char_to_send2);
	IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, char_to_send1);
	IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, char_to_send2);

	alt_u16  status_after = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);

	int freq = alt_timestamp_freq();

	printf("FREQUENCY: %d\n", freq);
	printf("STATUS BEFORE: %lu\n", (unsigned long)status_before);
	printf("STATUS AFTER: %lu\n", (unsigned long)status_after);

}
#endif


#ifdef PROJECT3_3
int main()
{
	IOWR_ALTERA_AVALON_UART_DIVISOR(UART_0_BASE, 20833);

	// A = 65 = 0b0100 0001
	// B = 66 = 0b0100 0010
	// U = 85 = 0b1010 0101
	// V = 86 = 0b1010 0110
	// W = 87 = 0b1010 0111
	char char_to_send1 = 'A';
	char char_to_send2 = 'W';
	char char_to_send3 = 'B';

	alt_u16  status_before = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);

	printf("Sending character1: %c, %d\n", char_to_send1, char_to_send1);
	printf("Sending character2: %c, %d\n", char_to_send2, char_to_send2);
	printf("Sending character3: %c, %d\n", char_to_send3, char_to_send3);

	IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, char_to_send1);
	IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, char_to_send2);
	IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, char_to_send3);

	alt_u16  status_after = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);

	int freq = alt_timestamp_freq();

	printf("FREQUENCY: %d\n", freq);
	printf("STATUS BEFORE: %lu\n", (unsigned long)status_before);
	printf("STATUS AFTER: %lu\n", (unsigned long)status_after);

}
#endif

#ifdef PROJECT4
int main()
{
	char* string  = "My name is Ronald\n";

	int len = strlen(string);
	int i = 0;

	for(;;) {
		if (i >= len)
		{
			break;
		}

		alt_u16  status = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);
		int trdy = (status >> 6) & 1;

		while(trdy == 0)
		{
			status = IORD_ALTERA_AVALON_UART_STATUS(UART_0_BASE);
			trdy = (status >> 6) & 1;
		}

		IOWR_ALTERA_AVALON_UART_TXDATA(UART_0_BASE, string[i++]);
	}
}
#endif
