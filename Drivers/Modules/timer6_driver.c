/*
 * timer6_driver.c
 *
 *  Created on: Jul 10, 2026
 *      Author: efe
 */

#include "stm32g4xx_hal.h"
#include "user_led_driver.h"

void timer6_init(void)
{
	//Enable TIM6 Clock
	//RCC->APB1ENR1 |=(1<<4);
	__HAL_RCC_TIM6_CLK_ENABLE();
	//Timer clock=48000 Mhz / 48000= 1000 Hz (1 ms period)
	//TIM6->CR1 |=TIM_CR1_CEN;

	TIM6->PSC=47999;
	// Reload in every 100ms
	TIM6->ARR=99;
	//Enable Timer Update Interrupt
	TIM6->DIER |=TIM_DIER_UIE;
	//Enable TIM6 Interrupt on NVIC
	NVIC_EnableIRQ(TIM6_DAC_IRQn );
	NVIC_SetPriority(TIM6_DAC_IRQn,2);

}


void timer6_enable(void)
{
	TIM6->CR1 |=TIM_CR1_CEN;
}

	//Timer6 Interrupt Request Handler
void TIM6_DAC_IRQHandler(void)
{
	TIM6->SR &=~(TIM_SR_UIF);
	GPIOA->ODR ^=(1<<5);


	//user_led_on();
}
