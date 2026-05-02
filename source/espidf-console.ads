--
--  Copyright (C) 2026, Vadim Godunko
--
--  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
--

pragma Ada_2022;

private with System.Storage_Elements;

package ESPIDF.Console is

   type esp_console_repl_config_t is limited private;

   type esp_console_dev_uart_config_t is limited private;

   type esp_console_repl_t_Access is private;

   Null_esp_console_repl_t_Access : constant esp_console_repl_t_Access;

   procedure Initialize (Configuration : out esp_console_repl_config_t);

   procedure Initialize (Configuration : out esp_console_dev_uart_config_t);

   function esp_console_new_repl_uart
     (dev_config  : esp_console_dev_uart_config_t;
      repl_config : esp_console_repl_config_t;
      ret_repl    : out esp_console_repl_t_Access) return ESPIDF.esp_err_t
      with Import, Convention => C,
           Link_Name => "esp_console_new_repl_uart";

   function esp_console_start_repl
     (repl : esp_console_repl_t_Access) return ESPIDF.esp_err_t
      with Import, Convention => C,
           Link_Name => "esp_console_start_repl";

   function esp_console_stop_repl
     (repl : esp_console_repl_t_Access) return ESPIDF.esp_err_t
      with Import, Convention => C,
           Link_Name => "esp_console_stop_repl";

private

   sizeof_esp_console_repl_config_t : constant int
      with Import, Convention => C,
           Link_Name => "__ada_sizeof_esp_console_repl_config_t";

   type esp_console_repl_config_t_Storage is
     new System.Storage_Elements.Storage_Array
       (1 .. System.Storage_Elements.Storage_Count
               (sizeof_esp_console_repl_config_t)) with Convention => C;

   type esp_console_repl_config_t is record
      Storage : esp_console_repl_config_t_Storage := [others => 0];
   end record with Convention => C;

   sizeof_esp_console_dev_uart_config_t : constant int
      with Import, Convention => C,
           Link_Name => "__ada_sizeof_esp_console_dev_uart_config_t";

   type esp_console_dev_uart_config_t_Storage is
     new System.Storage_Elements.Storage_Array
       (1 .. System.Storage_Elements.Storage_Count
               (sizeof_esp_console_dev_uart_config_t)) with Convention => C;

   type esp_console_dev_uart_config_t is record
      Storage : esp_console_dev_uart_config_t_Storage := [others => 0];
   end record with Convention => C;

   type esp_console_repl_t_Access is new System.Address;

   Null_esp_console_repl_t_Access : constant esp_console_repl_t_Access :=
     esp_console_repl_t_Access (System.Null_Address);

end ESPIDF.Console;