################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-filo.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-procutils.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-slab.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-strlib.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-strutils.c \
../Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.c \
../Middlewares/Third_Party/libosdp/utils/tests/test.c 

OBJS += \
./Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-filo.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-procutils.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-slab.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-strlib.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-strutils.o \
./Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.o \
./Middlewares/Third_Party/libosdp/utils/tests/test.o 

C_DEPS += \
./Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-filo.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-procutils.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-slab.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-strlib.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-strutils.d \
./Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.d \
./Middlewares/Third_Party/libosdp/utils/tests/test.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/Third_Party/libosdp/utils/tests/%.o Middlewares/Third_Party/libosdp/utils/tests/%.su Middlewares/Third_Party/libosdp/utils/tests/%.cyclo: ../Middlewares/Third_Party/libosdp/utils/tests/%.c Middlewares/Third_Party/libosdp/utils/tests/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_HAL_DRIVER -DSTM32H7A3xx -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I../../Middlewares/Third_Party/libosdp/include -I../../Middlewares/Third_Party/libosdp/src -I../../Middlewares/Third_Party/libosdp/utils/include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-utils-2f-tests

clean-Middlewares-2f-Third_Party-2f-libosdp-2f-utils-2f-tests:
	-$(RM) ./Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.d ./Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.o ./Middlewares/Third_Party/libosdp/utils/tests/test-bus-server.su ./Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.d ./Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.o ./Middlewares/Third_Party/libosdp/utils/tests/test-circbuf.su ./Middlewares/Third_Party/libosdp/utils/tests/test-filo.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-filo.d ./Middlewares/Third_Party/libosdp/utils/tests/test-filo.o ./Middlewares/Third_Party/libosdp/utils/tests/test-filo.su ./Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.d ./Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.o ./Middlewares/Third_Party/libosdp/utils/tests/test-hashmap.su ./Middlewares/Third_Party/libosdp/utils/tests/test-procutils.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-procutils.d ./Middlewares/Third_Party/libosdp/utils/tests/test-procutils.o ./Middlewares/Third_Party/libosdp/utils/tests/test-procutils.su ./Middlewares/Third_Party/libosdp/utils/tests/test-slab.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-slab.d ./Middlewares/Third_Party/libosdp/utils/tests/test-slab.o ./Middlewares/Third_Party/libosdp/utils/tests/test-slab.su ./Middlewares/Third_Party/libosdp/utils/tests/test-strlib.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-strlib.d ./Middlewares/Third_Party/libosdp/utils/tests/test-strlib.o ./Middlewares/Third_Party/libosdp/utils/tests/test-strlib.su ./Middlewares/Third_Party/libosdp/utils/tests/test-strutils.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-strutils.d ./Middlewares/Third_Party/libosdp/utils/tests/test-strutils.o ./Middlewares/Third_Party/libosdp/utils/tests/test-strutils.su ./Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.d ./Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.o ./Middlewares/Third_Party/libosdp/utils/tests/test-workqueue.su ./Middlewares/Third_Party/libosdp/utils/tests/test.cyclo ./Middlewares/Third_Party/libosdp/utils/tests/test.d ./Middlewares/Third_Party/libosdp/utils/tests/test.o ./Middlewares/Third_Party/libosdp/utils/tests/test.su

.PHONY: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-utils-2f-tests

