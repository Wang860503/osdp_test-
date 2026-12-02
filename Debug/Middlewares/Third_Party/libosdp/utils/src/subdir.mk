################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Middlewares/Third_Party/libosdp/utils/src/circbuf.c \
../Middlewares/Third_Party/libosdp/utils/src/crc16.c \
../Middlewares/Third_Party/libosdp/utils/src/crc32.c \
../Middlewares/Third_Party/libosdp/utils/src/disjoint_set.c \
../Middlewares/Third_Party/libosdp/utils/src/event.c \
../Middlewares/Third_Party/libosdp/utils/src/filo.c \
../Middlewares/Third_Party/libosdp/utils/src/hashmap.c \
../Middlewares/Third_Party/libosdp/utils/src/list.c \
../Middlewares/Third_Party/libosdp/utils/src/logger.c \
../Middlewares/Third_Party/libosdp/utils/src/memory.c \
../Middlewares/Third_Party/libosdp/utils/src/queue.c \
../Middlewares/Third_Party/libosdp/utils/src/random.c \
../Middlewares/Third_Party/libosdp/utils/src/slab.c \
../Middlewares/Third_Party/libosdp/utils/src/stack.c \
../Middlewares/Third_Party/libosdp/utils/src/strlib.c \
../Middlewares/Third_Party/libosdp/utils/src/strutils.c \
../Middlewares/Third_Party/libosdp/utils/src/utils.c 

OBJS += \
./Middlewares/Third_Party/libosdp/utils/src/circbuf.o \
./Middlewares/Third_Party/libosdp/utils/src/crc16.o \
./Middlewares/Third_Party/libosdp/utils/src/crc32.o \
./Middlewares/Third_Party/libosdp/utils/src/disjoint_set.o \
./Middlewares/Third_Party/libosdp/utils/src/event.o \
./Middlewares/Third_Party/libosdp/utils/src/filo.o \
./Middlewares/Third_Party/libosdp/utils/src/hashmap.o \
./Middlewares/Third_Party/libosdp/utils/src/list.o \
./Middlewares/Third_Party/libosdp/utils/src/logger.o \
./Middlewares/Third_Party/libosdp/utils/src/memory.o \
./Middlewares/Third_Party/libosdp/utils/src/queue.o \
./Middlewares/Third_Party/libosdp/utils/src/random.o \
./Middlewares/Third_Party/libosdp/utils/src/slab.o \
./Middlewares/Third_Party/libosdp/utils/src/stack.o \
./Middlewares/Third_Party/libosdp/utils/src/strlib.o \
./Middlewares/Third_Party/libosdp/utils/src/strutils.o \
./Middlewares/Third_Party/libosdp/utils/src/utils.o 

C_DEPS += \
./Middlewares/Third_Party/libosdp/utils/src/circbuf.d \
./Middlewares/Third_Party/libosdp/utils/src/crc16.d \
./Middlewares/Third_Party/libosdp/utils/src/crc32.d \
./Middlewares/Third_Party/libosdp/utils/src/disjoint_set.d \
./Middlewares/Third_Party/libosdp/utils/src/event.d \
./Middlewares/Third_Party/libosdp/utils/src/filo.d \
./Middlewares/Third_Party/libosdp/utils/src/hashmap.d \
./Middlewares/Third_Party/libosdp/utils/src/list.d \
./Middlewares/Third_Party/libosdp/utils/src/logger.d \
./Middlewares/Third_Party/libosdp/utils/src/memory.d \
./Middlewares/Third_Party/libosdp/utils/src/queue.d \
./Middlewares/Third_Party/libosdp/utils/src/random.d \
./Middlewares/Third_Party/libosdp/utils/src/slab.d \
./Middlewares/Third_Party/libosdp/utils/src/stack.d \
./Middlewares/Third_Party/libosdp/utils/src/strlib.d \
./Middlewares/Third_Party/libosdp/utils/src/strutils.d \
./Middlewares/Third_Party/libosdp/utils/src/utils.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/Third_Party/libosdp/utils/src/%.o Middlewares/Third_Party/libosdp/utils/src/%.su Middlewares/Third_Party/libosdp/utils/src/%.cyclo: ../Middlewares/Third_Party/libosdp/utils/src/%.c Middlewares/Third_Party/libosdp/utils/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_HAL_DRIVER -DSTM32H7A3xx -D__BARE_METAL__ -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/include" -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/src" -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/utils/include" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-utils-2f-src

clean-Middlewares-2f-Third_Party-2f-libosdp-2f-utils-2f-src:
	-$(RM) ./Middlewares/Third_Party/libosdp/utils/src/circbuf.cyclo ./Middlewares/Third_Party/libosdp/utils/src/circbuf.d ./Middlewares/Third_Party/libosdp/utils/src/circbuf.o ./Middlewares/Third_Party/libosdp/utils/src/circbuf.su ./Middlewares/Third_Party/libosdp/utils/src/crc16.cyclo ./Middlewares/Third_Party/libosdp/utils/src/crc16.d ./Middlewares/Third_Party/libosdp/utils/src/crc16.o ./Middlewares/Third_Party/libosdp/utils/src/crc16.su ./Middlewares/Third_Party/libosdp/utils/src/crc32.cyclo ./Middlewares/Third_Party/libosdp/utils/src/crc32.d ./Middlewares/Third_Party/libosdp/utils/src/crc32.o ./Middlewares/Third_Party/libosdp/utils/src/crc32.su ./Middlewares/Third_Party/libosdp/utils/src/disjoint_set.cyclo ./Middlewares/Third_Party/libosdp/utils/src/disjoint_set.d ./Middlewares/Third_Party/libosdp/utils/src/disjoint_set.o ./Middlewares/Third_Party/libosdp/utils/src/disjoint_set.su ./Middlewares/Third_Party/libosdp/utils/src/event.cyclo ./Middlewares/Third_Party/libosdp/utils/src/event.d ./Middlewares/Third_Party/libosdp/utils/src/event.o ./Middlewares/Third_Party/libosdp/utils/src/event.su ./Middlewares/Third_Party/libosdp/utils/src/filo.cyclo ./Middlewares/Third_Party/libosdp/utils/src/filo.d ./Middlewares/Third_Party/libosdp/utils/src/filo.o ./Middlewares/Third_Party/libosdp/utils/src/filo.su ./Middlewares/Third_Party/libosdp/utils/src/hashmap.cyclo ./Middlewares/Third_Party/libosdp/utils/src/hashmap.d ./Middlewares/Third_Party/libosdp/utils/src/hashmap.o ./Middlewares/Third_Party/libosdp/utils/src/hashmap.su ./Middlewares/Third_Party/libosdp/utils/src/list.cyclo ./Middlewares/Third_Party/libosdp/utils/src/list.d ./Middlewares/Third_Party/libosdp/utils/src/list.o ./Middlewares/Third_Party/libosdp/utils/src/list.su ./Middlewares/Third_Party/libosdp/utils/src/logger.cyclo ./Middlewares/Third_Party/libosdp/utils/src/logger.d ./Middlewares/Third_Party/libosdp/utils/src/logger.o ./Middlewares/Third_Party/libosdp/utils/src/logger.su ./Middlewares/Third_Party/libosdp/utils/src/memory.cyclo ./Middlewares/Third_Party/libosdp/utils/src/memory.d ./Middlewares/Third_Party/libosdp/utils/src/memory.o ./Middlewares/Third_Party/libosdp/utils/src/memory.su ./Middlewares/Third_Party/libosdp/utils/src/queue.cyclo ./Middlewares/Third_Party/libosdp/utils/src/queue.d ./Middlewares/Third_Party/libosdp/utils/src/queue.o ./Middlewares/Third_Party/libosdp/utils/src/queue.su ./Middlewares/Third_Party/libosdp/utils/src/random.cyclo ./Middlewares/Third_Party/libosdp/utils/src/random.d ./Middlewares/Third_Party/libosdp/utils/src/random.o ./Middlewares/Third_Party/libosdp/utils/src/random.su ./Middlewares/Third_Party/libosdp/utils/src/slab.cyclo ./Middlewares/Third_Party/libosdp/utils/src/slab.d ./Middlewares/Third_Party/libosdp/utils/src/slab.o ./Middlewares/Third_Party/libosdp/utils/src/slab.su ./Middlewares/Third_Party/libosdp/utils/src/stack.cyclo ./Middlewares/Third_Party/libosdp/utils/src/stack.d ./Middlewares/Third_Party/libosdp/utils/src/stack.o ./Middlewares/Third_Party/libosdp/utils/src/stack.su ./Middlewares/Third_Party/libosdp/utils/src/strlib.cyclo ./Middlewares/Third_Party/libosdp/utils/src/strlib.d ./Middlewares/Third_Party/libosdp/utils/src/strlib.o ./Middlewares/Third_Party/libosdp/utils/src/strlib.su ./Middlewares/Third_Party/libosdp/utils/src/strutils.cyclo ./Middlewares/Third_Party/libosdp/utils/src/strutils.d ./Middlewares/Third_Party/libosdp/utils/src/strutils.o ./Middlewares/Third_Party/libosdp/utils/src/strutils.su ./Middlewares/Third_Party/libosdp/utils/src/utils.cyclo ./Middlewares/Third_Party/libosdp/utils/src/utils.d ./Middlewares/Third_Party/libosdp/utils/src/utils.o ./Middlewares/Third_Party/libosdp/utils/src/utils.su

.PHONY: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-utils-2f-src

