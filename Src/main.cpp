#include <headers.hpp>

int main(void) {
  /*Initialize LED*/
  led_init();

  /*Initialize TIM3*/
  tim3_1hz_init();

  while (1) {
    /*Toggle LED*/
    led_toggle();

    /*Wait for Update Interrupt Flag(UIF)*/
    while (!(TIM3->SR & SR_UIF)) {
    }

    /*Clear UIF*/
    TIM3->SR &= ~SR_UIF;
  }
}
