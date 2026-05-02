/*
 *  Copyright (C) 2026, Vadim Godunko
 *
 *  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 */

#include "sdkconfig.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "esp_console.h"

int __ada_sizeof_esp_console_repl_config_t = sizeof (esp_console_repl_config_t);

void __ada_esp_console_repl_config_t__default(esp_console_repl_config_t *config) {
    *config = (esp_console_repl_config_t) ESP_CONSOLE_REPL_CONFIG_DEFAULT();
}

#if CONFIG_ESP_CONSOLE_UART_DEFAULT || CONFIG_ESP_CONSOLE_UART_CUSTOM

int __ada_sizeof_esp_console_dev_uart_config_t = sizeof (esp_console_dev_uart_config_t);

void __ada_esp_console_dev_uart_config_t__default (esp_console_dev_uart_config_t *config) {
    *config = (esp_console_dev_uart_config_t) ESP_CONSOLE_DEV_UART_CONFIG_DEFAULT();
}

#endif // CONFIG_ESP_CONSOLE_UART_DEFAULT || CONFIG_ESP_CONSOLE_UART_CUSTOM