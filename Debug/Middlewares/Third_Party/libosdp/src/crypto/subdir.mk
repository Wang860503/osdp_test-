################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Middlewares/Third_Party/libosdp/src/crypto/tinyaes.c \
../Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.c 

OBJS += \
./Middlewares/Third_Party/libosdp/src/crypto/tinyaes.o \
./Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.o 

C_DEPS += \
./Middlewares/Third_Party/libosdp/src/crypto/tinyaes.d \
./Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/Third_Party/libosdp/src/crypto/%.o Middlewares/Third_Party/libosdp/src/crypto/%.su Middlewares/Third_Party/libosdp/src/crypto/%.cyclo: ../Middlewares/Third_Party/libosdp/src/crypto/%.c Middlewares/Third_Party/libosdp/src/crypto/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_HAL_DRIVER -DSTM32H7A3xx -D__BARE_METAL__ -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/include" -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/src" -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/utils/include" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-src-2f-crypto

clean-Middlewares-2f-Third_Party-2f-libosdp-2f-src-2f-crypto:
	-$(RM) ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes.cyclo ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes.d ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes.o ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes.su ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.cyclo ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.d ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.o ./Middlewares/Third_Party/libosdp/src/crypto/tinyaes_src.su

.PHONY: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-src-2f-crypto

