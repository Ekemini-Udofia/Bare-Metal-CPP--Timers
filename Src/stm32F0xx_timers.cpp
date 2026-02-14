#include <stm32F0xx_timers.hpp>

#define TIM3_EN (1U << 0)
#define CR1_CEN (1U << 0)

void tim3_1hz_init(void) {
  /*Enable clock access to tim2*/
  RCC->AHBENR |= TIM3_EN;

  /*Set prescaler value*/
  TIM3->PSC = 1600 - 1;

  /*Set auto reload value*/
  TIM3->ARR = 10000 - 1;

  /*Clear counter*/
  TIM3->CNT = 0;

  /*Enable Timer*/
  TIM3->CR1 = CR1_CEN;
}
