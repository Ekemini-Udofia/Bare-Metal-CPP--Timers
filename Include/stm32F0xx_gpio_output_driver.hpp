#ifndef _STM32F0x_GPIO_OUTPUT_DRIVER_
#define _STM32F0x_GPIO_OUTPUT_DRIVER_

#include <stm32f0xx.h>

void led_init(void);
void led_toggle(void);
void led_on(void);
void led_off(void);

#endif  // _STM32F0x_GPIO_OUTPUT_DRIVER_
