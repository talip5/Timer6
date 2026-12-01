################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (14.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/Modules/timer6_driver.c \
../Drivers/Modules/user_led_driver.c 

OBJS += \
./Drivers/Modules/timer6_driver.o \
./Drivers/Modules/user_led_driver.o 

C_DEPS += \
./Drivers/Modules/timer6_driver.d \
./Drivers/Modules/user_led_driver.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/Modules/%.o Drivers/Modules/%.su Drivers/Modules/%.cyclo: ../Drivers/Modules/%.c Drivers/Modules/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32G474xx -c -I../Core/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32G4xx/Include -I../Drivers/CMSIS/Include -I../Drivers/Modules -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-Modules

clean-Drivers-2f-Modules:
	-$(RM) ./Drivers/Modules/timer6_driver.cyclo ./Drivers/Modules/timer6_driver.d ./Drivers/Modules/timer6_driver.o ./Drivers/Modules/timer6_driver.su ./Drivers/Modules/user_led_driver.cyclo ./Drivers/Modules/user_led_driver.d ./Drivers/Modules/user_led_driver.o ./Drivers/Modules/user_led_driver.su

.PHONY: clean-Drivers-2f-Modules

