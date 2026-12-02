################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Middlewares/Third_Party/libosdp/src/osdp_bio.c \
../Middlewares/Third_Party/libosdp/src/osdp_common.c \
../Middlewares/Third_Party/libosdp/src/osdp_cp.c \
../Middlewares/Third_Party/libosdp/src/osdp_file.c \
../Middlewares/Third_Party/libosdp/src/osdp_metrics.c \
../Middlewares/Third_Party/libosdp/src/osdp_multipart.c \
../Middlewares/Third_Party/libosdp/src/osdp_pd.c \
../Middlewares/Third_Party/libosdp/src/osdp_phy.c \
../Middlewares/Third_Party/libosdp/src/osdp_piv.c \
../Middlewares/Third_Party/libosdp/src/osdp_sc.c \
../Middlewares/Third_Party/libosdp/src/osdp_trs.c 

OBJS += \
./Middlewares/Third_Party/libosdp/src/osdp_bio.o \
./Middlewares/Third_Party/libosdp/src/osdp_common.o \
./Middlewares/Third_Party/libosdp/src/osdp_cp.o \
./Middlewares/Third_Party/libosdp/src/osdp_file.o \
./Middlewares/Third_Party/libosdp/src/osdp_metrics.o \
./Middlewares/Third_Party/libosdp/src/osdp_multipart.o \
./Middlewares/Third_Party/libosdp/src/osdp_pd.o \
./Middlewares/Third_Party/libosdp/src/osdp_phy.o \
./Middlewares/Third_Party/libosdp/src/osdp_piv.o \
./Middlewares/Third_Party/libosdp/src/osdp_sc.o \
./Middlewares/Third_Party/libosdp/src/osdp_trs.o 

C_DEPS += \
./Middlewares/Third_Party/libosdp/src/osdp_bio.d \
./Middlewares/Third_Party/libosdp/src/osdp_common.d \
./Middlewares/Third_Party/libosdp/src/osdp_cp.d \
./Middlewares/Third_Party/libosdp/src/osdp_file.d \
./Middlewares/Third_Party/libosdp/src/osdp_metrics.d \
./Middlewares/Third_Party/libosdp/src/osdp_multipart.d \
./Middlewares/Third_Party/libosdp/src/osdp_pd.d \
./Middlewares/Third_Party/libosdp/src/osdp_phy.d \
./Middlewares/Third_Party/libosdp/src/osdp_piv.d \
./Middlewares/Third_Party/libosdp/src/osdp_sc.d \
./Middlewares/Third_Party/libosdp/src/osdp_trs.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/Third_Party/libosdp/src/%.o Middlewares/Third_Party/libosdp/src/%.su Middlewares/Third_Party/libosdp/src/%.cyclo: ../Middlewares/Third_Party/libosdp/src/%.c Middlewares/Third_Party/libosdp/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_HAL_DRIVER -DSTM32H7A3xx -D__BARE_METAL__ -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/include" -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/src" -I"C:/Users/105799/Desktop/osdp_test/osdp_test/Middlewares/Third_Party/libosdp/utils/include" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-src

clean-Middlewares-2f-Third_Party-2f-libosdp-2f-src:
	-$(RM) ./Middlewares/Third_Party/libosdp/src/osdp_bio.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_bio.d ./Middlewares/Third_Party/libosdp/src/osdp_bio.o ./Middlewares/Third_Party/libosdp/src/osdp_bio.su ./Middlewares/Third_Party/libosdp/src/osdp_common.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_common.d ./Middlewares/Third_Party/libosdp/src/osdp_common.o ./Middlewares/Third_Party/libosdp/src/osdp_common.su ./Middlewares/Third_Party/libosdp/src/osdp_cp.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_cp.d ./Middlewares/Third_Party/libosdp/src/osdp_cp.o ./Middlewares/Third_Party/libosdp/src/osdp_cp.su ./Middlewares/Third_Party/libosdp/src/osdp_file.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_file.d ./Middlewares/Third_Party/libosdp/src/osdp_file.o ./Middlewares/Third_Party/libosdp/src/osdp_file.su ./Middlewares/Third_Party/libosdp/src/osdp_metrics.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_metrics.d ./Middlewares/Third_Party/libosdp/src/osdp_metrics.o ./Middlewares/Third_Party/libosdp/src/osdp_metrics.su ./Middlewares/Third_Party/libosdp/src/osdp_multipart.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_multipart.d ./Middlewares/Third_Party/libosdp/src/osdp_multipart.o ./Middlewares/Third_Party/libosdp/src/osdp_multipart.su ./Middlewares/Third_Party/libosdp/src/osdp_pd.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_pd.d ./Middlewares/Third_Party/libosdp/src/osdp_pd.o ./Middlewares/Third_Party/libosdp/src/osdp_pd.su ./Middlewares/Third_Party/libosdp/src/osdp_phy.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_phy.d ./Middlewares/Third_Party/libosdp/src/osdp_phy.o ./Middlewares/Third_Party/libosdp/src/osdp_phy.su ./Middlewares/Third_Party/libosdp/src/osdp_piv.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_piv.d ./Middlewares/Third_Party/libosdp/src/osdp_piv.o ./Middlewares/Third_Party/libosdp/src/osdp_piv.su ./Middlewares/Third_Party/libosdp/src/osdp_sc.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_sc.d ./Middlewares/Third_Party/libosdp/src/osdp_sc.o ./Middlewares/Third_Party/libosdp/src/osdp_sc.su ./Middlewares/Third_Party/libosdp/src/osdp_trs.cyclo ./Middlewares/Third_Party/libosdp/src/osdp_trs.d ./Middlewares/Third_Party/libosdp/src/osdp_trs.o ./Middlewares/Third_Party/libosdp/src/osdp_trs.su

.PHONY: clean-Middlewares-2f-Third_Party-2f-libosdp-2f-src

