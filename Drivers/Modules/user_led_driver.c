/*
 * user_led_driver.c
 *
 *  Created on: Jul 10, 2026
 *      Author: efe
 */

#include "stm32g4xx_hal.h"

void user_led_init(void)
{

	RCC->AHB2ENR |=(1<<0);

	GPIOA->MODER |=(1<<10);
	GPIOA->MODER &=~(1<<11);

	GPIOA->OTYPER &=~(1<<5);

	GPIOA->OSPEEDR &=~(1<<10);
	GPIOA->OSPEEDR &=~(1<<11);
}

void user_led_on(void)
{
	 GPIOA->ODR |=(1<<5);
}
void user_led_off(void)
{
	 GPIOA->ODR &=~(1<<5);
}
