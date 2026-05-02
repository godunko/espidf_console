--
--  Copyright (C) 2026, Vadim Godunko
--
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--

--  pragma Ada_2022;

package body ESPIDF.Console is

   ----------------
   -- Initialize --
   ----------------

   procedure Initialize (Configuration : out esp_console_dev_uart_config_t) is
      procedure Internal
        (Configuration : out esp_console_dev_uart_config_t)
         with Import, Convention => C,
              Link_Name => "__ada_esp_console_dev_uart_config_t__default";

   begin
      Internal (Configuration);
   end Initialize;

   ----------------
   -- Initialize --
   ----------------

   procedure Initialize (Configuration : out esp_console_repl_config_t) is
      procedure Internal
        (Configuration : out esp_console_repl_config_t)
         with Import, Convention => C,
              Link_Name => "__ada_esp_console_repl_config_t__default";

   begin
      Internal (Configuration);
   end Initialize;

end ESPIDF.Console;