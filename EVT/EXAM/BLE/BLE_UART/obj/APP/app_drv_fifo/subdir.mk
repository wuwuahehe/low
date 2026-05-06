################################################################################
# MRS Version: 2.1.0
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../APP/app_drv_fifo/app_drv_fifo.c 

C_DEPS += \
./APP/app_drv_fifo/app_drv_fifo.d 

OBJS += \
./APP/app_drv_fifo/app_drv_fifo.o 



# Each subdirectory must supply rules for building sources it contributes
APP/app_drv_fifo/%.o: ../APP/app_drv_fifo/%.c
	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -mcmodel=medany -msmall-data-limit=8 -mno-save-restore -fmax-errors=20 -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -g -DDEBUG=1 -DCH592 -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Startup" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/Profile/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/StdPeriphDriver/inc" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/HAL/include" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/Ld" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/LIB" -I"d:/project/version2/CH592EVT/EVT/EXAM/SRC/RVMSIS" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/app_drv_fifo" -I"d:/project/version2/CH592EVT/EVT/EXAM/BLE/BLE_UART/APP/ble_uart_service" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
