/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include <stdio.h>
#include <stdlib.h>
#include <osdp.h>
#include <stdint.h>
/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */

/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

UART_HandleTypeDef huart1;
UART_HandleTypeDef huart2;

/* USER CODE BEGIN PV */
#define OSDP_RX_BUF_SIZE 512

static uint8_t osdp_rx_ring[OSDP_RX_BUF_SIZE];
static volatile uint16_t rx_head = 0;
static volatile uint16_t rx_tail = 0;
static uint8_t uart_rx_byte = 0;
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
static void MPU_Config(void);
static void MX_GPIO_Init(void);
static void MX_USART2_UART_Init(void);
static void MX_USART1_UART_Init(void);
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */
/**
 * This method overrides the one provided by libosdp. It should return
 * a millisecond reference point from some tick source.
 */
int64_t osdp_millis_now()
{
	return (int64_t)HAL_GetTick();;
}

int sample_cp_send_func(void *data, uint8_t *buf, int len)
{
	UART_HandleTypeDef *huart = (UART_HandleTypeDef *)data;
		if (HAL_UART_Transmit(huart, buf, (uint16_t)len, 100) == HAL_OK) {
			return len;
		}
		return -1;
}

int sample_cp_recv_func(void *data, uint8_t *buf, int len)
{
	(void)data;
	int count = 0;

	while (count < len && rx_tail != rx_head) {
		buf[count++] = osdp_rx_ring[rx_tail];
		rx_tail = (rx_tail + 1U) % OSDP_RX_BUF_SIZE;
	}
	return count;
}

void sample_cp_flush_func(void *data)
{
	(void)data;
	rx_tail = rx_head;
}

void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart)
{
	if (huart->Instance == USART2) {
		uint16_t next_head = (rx_head + 1U) % OSDP_RX_BUF_SIZE;
		if (next_head != rx_tail) {
			osdp_rx_ring[rx_head] = uart_rx_byte;
			rx_head = next_head;
		}
		HAL_UART_Receive_IT(&huart2, &uart_rx_byte, 1);
	}
}

void HAL_UART_ErrorCallback(UART_HandleTypeDef *huart)
{
	if (huart->Instance == USART2) {
		__HAL_UART_CLEAR_OREFLAG(huart);
		__HAL_UART_CLEAR_NEFLAG(huart);
		__HAL_UART_CLEAR_FEFLAG(huart);
		HAL_UART_Receive_IT(&huart2, &uart_rx_byte, 1);
	}
}

osdp_pd_info_t pd_info[] = {
	{
		.address = 101,
		.baud_rate = 115200,
		.flags = 0,
		.scbk = NULL,
	},
};

static struct osdp_channel cp_channel = {
	.data = &huart2,
	.send = sample_cp_send_func,
	.recv = sample_cp_recv_func,
	.flush = sample_cp_flush_func,
};

static const char *completion_status_name(enum osdp_completion_status status)
{
	switch (status) {
	case OSDP_COMPLETION_OK:       return "OK";
	case OSDP_COMPLETION_FAILED:   return "FAILED";
	case OSDP_COMPLETION_FLUSHED:  return "FLUSHED";
	case OSDP_COMPLETION_ABORTED:  return "ABORTED";
	default:                       return "?";
	}
}

/**
 * Ownership of a submitted command returns here, exactly once, whatever its
 * fate: it was answered by the PD (OK), it failed (FAILED), it was dropped by
 * osdp_cp_flush_commands() (FLUSHED), or the context was torn down with it
 * still queued (ABORTED). This is where a heap-allocated command is freed --
 * do it here and nowhere else, and the application never has to track which
 * commands are still in flight.
 *
 * Runs on the thread that called osdp_cp_refresh() (or flush/teardown), so
 * keep it short: no blocking, no long work.
 */
static void cp_command_completion(void *arg, int pd, struct osdp_cmd *cmd,
				  enum osdp_completion_status status)
{
	(void)(arg);

	printf("CP: PD%d command %d completed: %s\n", pd, cmd->id,
	       completion_status_name(status));

	/* Last use of cmd -- ownership ends here. */
	free(cmd);
}

/**
 * Commands are queued *by reference*: libosdp does not copy them. A submitted
 * command must stay alive and unmodified until its completion callback fires,
 * so it cannot live on the stack of a function that returns, and it cannot be
 * reused for a second submission while the first is still queued.
 *
 * Allocating per command and freeing in the completion callback is the
 * simplest correct pattern -- submit and forget.
 */
static int cp_submit_led_command(osdp_t *ctx, int pd)
{
	struct osdp_cmd *cmd = calloc(1, sizeof(struct osdp_cmd));

	if (cmd == NULL) {
		return -1;
	}

	cmd->id = OSDP_CMD_LED;
	cmd->led.reader = 0;
	cmd->led.led_number = 0;
	cmd->led.temporary.control_code = OSDP_CMD_LED_TEMPORARY_CC_SET;
	cmd->led.temporary.on_count = 10;
	cmd->led.temporary.off_count = 10;
	cmd->led.temporary.on_color = OSDP_LED_COLOR_GREEN;
	cmd->led.temporary.off_color = OSDP_LED_COLOR_NONE;
	cmd->led.temporary.timer_count = 20;

	if (osdp_cp_submit_command(ctx, pd, cmd)) {
		/* Rejected: the command was never queued, so no completion
		 * callback will fire for it. It is ours to free right now. */
		printf("CP: failed to submit LED command\n");
		free(cmd);
		return -1;
	}

	/* Accepted. The completion callback owns it from here -- do not touch
	 * cmd again, it may already have been freed. */
	return 0;
}

static void u64_to_dec(uint64_t val, char *out, size_t out_size)
{
	char tmp[21];
	int pos = 0;

	if (out_size == 0) {
		return;
	}
	if (val == 0) {
		out[0] = '0';
		out[1] = '\0';
		return;
	}
	while (val > 0 && pos < (int)sizeof(tmp)) {
		tmp[pos++] = (char)('0' + (val % 10ULL));
		val /= 10ULL;
	}
	int i = 0;
	while (pos > 0 && i < (int)out_size - 1) {
		out[i++] = tmp[--pos];
	}
	out[i] = '\0';
}

static int osdp_event_callback(void *arg, int pd, struct osdp_event *event)
{
	(void)arg;

	if (event->type == OSDP_EVENT_CARDREAD) {
		struct osdp_event_cardread *cr = &event->cardread;
		int nbytes;

		if (cr->format == OSDP_CARD_FMT_ASCII) {
			nbytes = cr->length;
		} else {
			nbytes = (cr->length + 7) / 8;
		}

		if (nbytes > OSDP_EVENT_CARDREAD_MAX_DATALEN) {
			nbytes = OSDP_EVENT_CARDREAD_MAX_DATALEN;
		}
		if (nbytes < 0) {
			nbytes = 0;
		}

		printf("\r\n====================================\r\n");
		printf("[Event] Receive a card signal! (From Reader %d)\r\n", pd);
		printf("Format : %d\r\n", cr->format);
		printf("Length : %u\r\n", cr->length);
		printf("Card number (Hex) : ");

		uint64_t raw_val = 0;
		for (int i = 0; i < nbytes; i++) {
			printf("%02X ", cr->data[i]);
			if (i < 8) {
				raw_val = (raw_val << 8) | cr->data[i];
			}
		}
		printf("\r\n");

		if (cr->format == OSDP_CARD_FMT_ASCII) {
			printf("Card data (ASCII) : %.*s\r\n", nbytes, (const char *)cr->data);
		} else if (nbytes > 0 && nbytes <= 8) {
			/* 消除非 8 倍數 bit 長度（如 Wiegand 26/34-bit）在最後一 byte 的低位補零 */
			int unused_bits = (nbytes * 8) - (int)cr->length;
			if (unused_bits > 0 && unused_bits < 8) {
				raw_val >>= unused_bits;
			}

			char dec_str[21];
			u64_to_dec(raw_val, dec_str, sizeof(dec_str));
			printf("Card number (Dec) : %s\r\n", dec_str);
		}

		printf("====================================\r\n");
	}

	return 0;
}

 void *osdp_calloc(size_t nmemb, size_t size)
{
    return calloc(nmemb, size);
}

 void osdp_free(void *ptr)
{
    free(ptr);
}

 uint32_t rand_u32(void)
{
	 static uint32_t seed = 0;
	     if (seed == 0) {
	         seed = HAL_GetTick() ^ SysTick->VAL ^ 0xA5A55A5AUL;
	     }
	     seed ^= seed << 13;
	     seed ^= seed >> 17;
	     seed ^= seed << 5;
	     return seed;
}

 int __io_putchar(int ch)
 {
 	HAL_UART_Transmit(&huart1, (uint8_t *)&ch, 1, 10);
 	return ch;
 }

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{

  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MPU Configuration--------------------------------------------------------*/
  MPU_Config();

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_USART2_UART_Init();
  MX_USART1_UART_Init();
  /* USER CODE BEGIN 2 */
  setvbuf(stdout, NULL, _IONBF, 0);
  HAL_UART_Receive_IT(&huart2, &uart_rx_byte, 1);
  /* USER CODE END 2 */

  /* Infinite loop */
    /* USER CODE BEGIN WHILE */
    osdp_t *ctx;
    uint32_t last_cmd_tick = 0;

    osdp_logger_init("osdp::cp", OSDP_LOG_INFO, NULL);

    ctx = osdp_cp_setup(&cp_channel, 1, pd_info);
    if (ctx == NULL) {
        Error_Handler();
    }

    osdp_cp_set_command_completion_callback(ctx, cp_command_completion, NULL);
    osdp_cp_set_event_callback(ctx, osdp_event_callback, NULL);

    printf("hello osdp\n");

    while (1) {
        uint8_t online_mask = 0;

        osdp_get_status_mask(ctx, &online_mask);

        if ((online_mask & (1 << 0)) && (HAL_GetTick() - last_cmd_tick >= 3000U)) {
            last_cmd_tick = HAL_GetTick();
            cp_submit_led_command(ctx, 0);
        }

        osdp_cp_refresh(ctx);
        HAL_Delay(5);
    }
    /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /*AXI clock gating */
  RCC->CKGAENR = 0xE003FFFF;

  /** Supply configuration update enable
  */
  HAL_PWREx_ConfigSupply(PWR_LDO_SUPPLY);

  /** Configure the main internal regulator output voltage
  */
  __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE3);

  while(!__HAL_PWR_GET_FLAG(PWR_FLAG_VOSRDY)) {}

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI;
  RCC_OscInitStruct.HSIState = RCC_HSI_DIV1;
  RCC_OscInitStruct.HSICalibrationValue = 64;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_NONE;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2
                              |RCC_CLOCKTYPE_D3PCLK1|RCC_CLOCKTYPE_D1PCLK1;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_HSI;
  RCC_ClkInitStruct.SYSCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_HCLK_DIV1;
  RCC_ClkInitStruct.APB3CLKDivider = RCC_APB3_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_APB1_DIV1;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_APB2_DIV1;
  RCC_ClkInitStruct.APB4CLKDivider = RCC_APB4_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_2) != HAL_OK)
  {
    Error_Handler();
  }
}

/**
  * @brief USART1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_USART1_UART_Init(void)
{

  /* USER CODE BEGIN USART1_Init 0 */

  /* USER CODE END USART1_Init 0 */

  /* USER CODE BEGIN USART1_Init 1 */

  /* USER CODE END USART1_Init 1 */
  huart1.Instance = USART1;
  huart1.Init.BaudRate = 115200;
  huart1.Init.WordLength = UART_WORDLENGTH_8B;
  huart1.Init.StopBits = UART_STOPBITS_1;
  huart1.Init.Parity = UART_PARITY_NONE;
  huart1.Init.Mode = UART_MODE_TX_RX;
  huart1.Init.HwFlowCtl = UART_HWCONTROL_NONE;
  huart1.Init.OverSampling = UART_OVERSAMPLING_16;
  huart1.Init.OneBitSampling = UART_ONE_BIT_SAMPLE_DISABLE;
  huart1.Init.ClockPrescaler = UART_PRESCALER_DIV1;
  huart1.AdvancedInit.AdvFeatureInit = UART_ADVFEATURE_NO_INIT;
  if (HAL_UART_Init(&huart1) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_SetTxFifoThreshold(&huart1, UART_TXFIFO_THRESHOLD_1_8) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_SetRxFifoThreshold(&huart1, UART_RXFIFO_THRESHOLD_1_8) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_DisableFifoMode(&huart1) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN USART1_Init 2 */

  /* USER CODE END USART1_Init 2 */

}

/**
  * @brief USART2 Initialization Function
  * @param None
  * @retval None
  */
static void MX_USART2_UART_Init(void)
{

  /* USER CODE BEGIN USART2_Init 0 */

  /* USER CODE END USART2_Init 0 */

  /* USER CODE BEGIN USART2_Init 1 */

  /* USER CODE END USART2_Init 1 */
  huart2.Instance = USART2;
  huart2.Init.BaudRate = 115200;
  huart2.Init.WordLength = UART_WORDLENGTH_8B;
  huart2.Init.StopBits = UART_STOPBITS_1;
  huart2.Init.Parity = UART_PARITY_NONE;
  huart2.Init.Mode = UART_MODE_TX_RX;
  huart2.Init.HwFlowCtl = UART_HWCONTROL_NONE;
  huart2.Init.OverSampling = UART_OVERSAMPLING_16;
  huart2.Init.OneBitSampling = UART_ONE_BIT_SAMPLE_DISABLE;
  huart2.Init.ClockPrescaler = UART_PRESCALER_DIV1;
  huart2.AdvancedInit.AdvFeatureInit = UART_ADVFEATURE_NO_INIT;
  if (HAL_RS485Ex_Init(&huart2, UART_DE_POLARITY_HIGH, 0, 0) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_SetTxFifoThreshold(&huart2, UART_TXFIFO_THRESHOLD_1_8) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_SetRxFifoThreshold(&huart2, UART_RXFIFO_THRESHOLD_1_8) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_DisableFifoMode(&huart2) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN USART2_Init 2 */

  /* USER CODE END USART2_Init 2 */

}

/**
  * @brief GPIO Initialization Function
  * @param None
  * @retval None
  */
static void MX_GPIO_Init(void)
{
  /* USER CODE BEGIN MX_GPIO_Init_1 */

  /* USER CODE END MX_GPIO_Init_1 */

  /* GPIO Ports Clock Enable */
  __HAL_RCC_GPIOA_CLK_ENABLE();

  /* USER CODE BEGIN MX_GPIO_Init_2 */

  /* USER CODE END MX_GPIO_Init_2 */
}

/* USER CODE BEGIN 4 */

/* USER CODE END 4 */

 /* MPU Configuration */

void MPU_Config(void)
{
  MPU_Region_InitTypeDef MPU_InitStruct = {0};

  /* Disables the MPU */
  HAL_MPU_Disable();

  /** Initializes and configures the Region and the memory to be protected
  */
  MPU_InitStruct.Enable = MPU_REGION_ENABLE;
  MPU_InitStruct.Number = MPU_REGION_NUMBER0;
  MPU_InitStruct.BaseAddress = 0x0;
  MPU_InitStruct.Size = MPU_REGION_SIZE_4GB;
  MPU_InitStruct.SubRegionDisable = 0x87;
  MPU_InitStruct.TypeExtField = MPU_TEX_LEVEL0;
  MPU_InitStruct.AccessPermission = MPU_REGION_NO_ACCESS;
  MPU_InitStruct.DisableExec = MPU_INSTRUCTION_ACCESS_DISABLE;
  MPU_InitStruct.IsShareable = MPU_ACCESS_SHAREABLE;
  MPU_InitStruct.IsCacheable = MPU_ACCESS_NOT_CACHEABLE;
  MPU_InitStruct.IsBufferable = MPU_ACCESS_NOT_BUFFERABLE;

  HAL_MPU_ConfigRegion(&MPU_InitStruct);
  /* Enables the MPU */
  HAL_MPU_Enable(MPU_PRIVILEGED_DEFAULT);

}

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}
#ifdef USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
