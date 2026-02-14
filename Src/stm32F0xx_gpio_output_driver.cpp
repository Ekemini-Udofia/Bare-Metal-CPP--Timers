#include <stm32F0xx_gpio_output_driver.hpp>

// Bit mask for GPIOA pin 4
#define PIN4 (1U << 4)

#define LED_BS4 (1U << 4)   // Bit Set Pin 4
#define LED_BR4 (1U << 20)  // Bit Reset Pin 4

void led_init(void) {
  // Enable clocl access to GPIOA
  RCC->AHBENR |= RCC_AHBENR_GPIOAEN;
  // Set PA5 to Output Mode
  GPIOA->MODER |= (1U << 8);
  GPIOA->MODER &= ~(1U << 9);
}

void led_toggle(void) {
  /*Toggle pin*/
  GPIOA->ODR ^= (1U << 4);
}

void led_on(void) {
  // Set PA5 to high
  GPIOA->BSRR |= LED_BS4;
}

void led_off(void) {
  // Set PA5 to low
  GPIOA->BSRR |= LED_BR4;
}
