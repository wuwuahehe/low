################################################################################
# MRS Version: 2.1.0
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/MCU.c \
d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/RTC.c \
d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/SLEEP.c 

C_DEPS += \
./HAL/MCU.d \
./HAL/RTC.d \
./HAL/SLEEP.d 

OBJS += \
./HAL/MCU.o \
./HAL/RTC.o \
./HAL/SLEEP.o 



# Each subdirectory must supply rules for building sources it contributes
HAL/MCU.o: d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/MCU.c
	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -mcmodel=medany -msmall-data-limit=8 -mno-save-restore -fmax-errors=20 -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -g -DDEBUG=1 -DCH592 -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Startup" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/Profile/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/StdPeriphDriver/inc" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Ld" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/LIB" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/RVMSIS" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/app_drv_fifo" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/ble_uart_service" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
HAL/RTC.o: d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/RTC.c
	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -mcmodel=medany -msmall-data-limit=8 -mno-save-restore -fmax-errors=20 -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -g -DDEBUG=1 -DCH592 -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Startup" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/Profile/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/StdPeriphDriver/inc" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Ld" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/LIB" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/RVMSIS" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/app_drv_fifo" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/ble_uart_service" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
HAL/SLEEP.o: d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/SLEEP.c
	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -mcmodel=medany -msmall-data-limit=8 -mno-save-restore -fmax-errors=20 -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -g -DDEBUG=1 -DCH592 -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Startup" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/Profile/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/StdPeriphDriver/inc" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Ld" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/LIB" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/RVMSIS" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/app_drv_fifo" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/ble_uart_service" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"

