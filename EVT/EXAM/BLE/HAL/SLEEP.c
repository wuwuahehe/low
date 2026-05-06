/********************************** (C) COPYRIGHT *******************************
 * File Name          : SLEEP.c
 * Author             : WCH
 * Version            : V1.2
 * Date               : 2022/01/18
 * Description        : 睡眠配置及其初始化
 *********************************************************************************
 * Copyright (c) 2021 Nanjing Qinheng Microelectronics Co., Ltd.
 * Attention: This software (modified or not) and binary are used for 
 * microcontroller manufactured by Nanjing Qinheng Microelectronics.
 *******************************************************************************/

/******************************************************************************/
/* 头文件包含 */
#include "HAL.h"
#include "peripheral.h"
/*******************************************************************************
 * @fn          CH59x_LowPower
 *
 * @brief       启动睡眠
 *
 * @param   time    - 唤醒的时间点（RTC绝对值）
 *
 * @return      state.
 */
#if 1
__INTERRUPT
__HIGH_CODE
void GPIOA_IRQHandler(void)
{
    GPIOTigFlag = 1;
    GPIOA_ClearITFlagBit(GPIO_Pin_4);
}
#endif

uint32_t CH59x_LowPower(uint32_t time)
{
#if(defined(HAL_SLEEP)) && (HAL_SLEEP == TRUE)
    volatile uint32_t i;
    uint32_t time_sleep, time_curr;
    unsigned long irq_status;
    
    // ========== 1. 业务前置判断（新增：参考CH58X的FLAG逻辑） ==========
    if(FLAG == 1) 
    {  // 等待接收数据，不进入睡眠
        #if(DEBUG == Debug_UART1)
        //printf(".                              ");
        #endif
        return 0;
    }
    // 提前唤醒
    if (time <= WAKE_UP_RTC_MAX_TIME) {
        time = time + (RTC_MAX_COUNT - WAKE_UP_RTC_MAX_TIME);
    } else {
        time = time - WAKE_UP_RTC_MAX_TIME;
    }

    SYS_DisableAllIrq(&irq_status);
    //printf("Sleep\r\n");
    time_curr = RTC_GetCycle32k();
    // 检测睡眠时间
    if (time < time_curr) {
        time_sleep = time + (RTC_MAX_COUNT - time_curr);
    } else {
        time_sleep = time - time_curr;
    }
    
    // 若睡眠时间小于最小睡眠时间或大于最大睡眠时间，则不睡眠
    if ((time_sleep < SLEEP_RTC_MIN_TIME) || 
        (time_sleep > SLEEP_RTC_MAX_TIME)) {
        SYS_RecoverIrq(irq_status);
        return 2;
    }

    // ========== 4. 配置GPIO唤醒源（新增核心逻辑） ==========
    GPIOA_ModeCfg(GPIO_Pin_4 , GPIO_ModeIN_PU);
    GPIOA_ITModeCfg(GPIO_Pin_4 , GPIO_ITMode_FallEdge); // 低电平唤醒
    PFIC_EnableIRQ(GPIO_A_IRQn);
    PWR_PeriphWakeUpCfg(ENABLE, RB_SLP_GPIO_WAKE, Long_Delay); // 启用GPIO唤醒

    RTC_SetTignTime(time);
    SYS_RecoverIrq(irq_status);
  #if(DEBUG == Debug_UART1) // 使用其他串口输出打印信息需要修改这行代码
    while((R8_UART1_LSR & RB_LSR_TX_ALL_EMP) == 0)
    {
        __nop();
    }
  #endif
    // LOW POWER-sleep模式
    if(!RTCTigFlag)
    {
        LowPower_Sleep(RB_PWR_RAM2K | RB_PWR_RAM24K | RB_PWR_EXTEND | RB_XT_PRE_EN );
        if(RTCTigFlag) // 注意如果使用了RTC以外的唤醒方式，需要注意此时32M晶振未稳定
        {
            // printf("RTCTigFlag\r\n");
             __nop();
        }
#if 1
        else if(GPIOTigFlag)
        {
            printf("GPIO_A_IRQn\r\n");
//            mDelaymS(5);
            FLAG = 1;
            PFIC_DisableIRQ(GPIO_A_IRQn);                               //关闭GPIO中断唤醒功能
            PWR_PeriphWakeUpCfg(DISABLE, RB_SLP_GPIO_WAKE, Long_Delay);

            GPIOA_SetBits(bTXD3);                                       //串口3初始化
            GPIOA_ModeCfg(bTXD3, GPIO_ModeOut_PP_5mA);
            GPIOA_ModeCfg(bRXD3, GPIO_ModeIN_PU);
            UART3_DefInit();

            UART3_ByteTrigCfg(UART_7BYTE_TRIG);                         //串口3中断初始化
            UART3_INTCfg(ENABLE, RB_IER_RECV_RDY | RB_IER_LINE_STAT);
            PFIC_EnableIRQ(UART3_IRQn);
        }
#endif
        HSECFG_Current(HSE_RCur_100); // 降为额定电流(低功耗函数中提升了HSE偏置电流)
        i = RTC_GetCycle32k();
        while(i == RTC_GetCycle32k());
        return 0;
    }
#endif
    return 3;
}

/*******************************************************************************
 * @fn      HAL_SleepInit
 *
 * @brief   配置睡眠唤醒的方式   - RTC唤醒，触发模式
 *
 * @param   None.
 *
 * @return  None.
 */
void HAL_SleepInit(void)
{
#if(defined(HAL_SLEEP)) && (HAL_SLEEP == TRUE)
    sys_safe_access_enable();
    R8_SLP_WAKE_CTRL |= RB_SLP_RTC_WAKE; // RTC唤醒
    sys_safe_access_disable();
    sys_safe_access_enable();
    R8_RTC_MODE_CTRL |= RB_RTC_TRIG_EN;  // 触发模式
    sys_safe_access_disable();
    PFIC_EnableIRQ(RTC_IRQn);
#endif
}
