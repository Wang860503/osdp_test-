################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Middlewares/Third_Party/libosdp/zephyr/src/osdp.c 

OBJS += \
./Middlewares/Third_Party/libosdp/zephyr/src/osdp.o 

C_DEPS += \
./Middlewares/Third_Party/libosdp/zephyr/src/osdp.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/Third_Party/libosdp/zephyr/src/%.o Middlewares/Third_Party/libosdp/zephyr/src/%.su Middlewares/Third_Party/libosdp/zephyr/src/%.cyclo: ../Middlewares/Third_Party/libosdp/zephyr/src/%.c Middlewares/Third_Party/libosdp/zephyr/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_HAL_DRIVER -DSTM32H7A3xx -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I../../Middlewares/Third_Party/libosdp/include -I../../Middlewares/Third_Party/libosdp/src -I../../Middlewares/Third_Party/libosdp/utils/include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-zephyr-2f-src

clean-Middlewares-2f-Third_Party-2f-libosdp-2f-zephyr-2f-src:
	-$(RM) ./Middlewares/Third_Party/libosdp/zephyr/src/osdp.cyclo ./Middlewares/Third_Party/libosdp/zephyr/src/osdp.d ./Middlewares/Third_Party/libosdp/zephyr/src/osdp.o ./Middlewares/Third_Party/libosdp/zephyr/src/osdp.su

.PHONY: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-zephyr-2f-src

