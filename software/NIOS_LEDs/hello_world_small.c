#include <stdio.h>
#include <unistd.h>
#include <system.h>
#include <io.h>
#include "input_data_arrays.h"

int main (void)
{
	printf("Welcome to Custom IP!");

	int array_size;

    array_size = sizeof(combined_trains_20k) / sizeof(combined_trains_20k[0]);

    printf("array size: %d\n",sizeof(combined_trains_20k));
    printf("array size: %d\n",sizeof(combined_trains_20k[0]));
    printf("array size: %d\n",array_size);

	/*for (int i = 0; i < array_size; i=i+1) {
	        printf("Value %d: %x\n", i, combined_trains_20k[i]);
			// send data
			IOWR(LEDS_0_BASE,1,combined_trains_20k[i]);
			usleep(10);
	    }*/

	// send transmit and configure data rate , assign transmit_rate = creg[15:0];
		//usleep(1000000);
		//IOWR(LEDS_0_BASE,0,0x000109C4); //20K --> ratio 50Mhz/20Khz = 2500 -->0x9C4
    	//IOWR(LEDS_0_BASE,0,0x0001C350); //20K --> ratio 50Mhz/20Khz = 2500 -->0x9C4


		// send stop
			//usleep(1000000);
			IOWR(LEDS_0_BASE,0,0x000209C4); //20K --> ratio 50Mhz/20Khz = 2500 -->0x9C4

		usleep(10000000);
		printf("configuration Reg : 0x%x\n",IORD(LEDS_0_BASE,0));
		printf("Data Reg : 0x%x\n",IORD(LEDS_0_BASE,1));
		printf("status Reg : 0x%x\n",IORD(LEDS_0_BASE,2));


	while(1)
	{}

	return 0;


}
