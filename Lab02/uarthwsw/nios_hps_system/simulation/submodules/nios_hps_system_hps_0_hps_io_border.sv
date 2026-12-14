// (C) 2001-2018 Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Intel Program License Subscription 
// Agreement, Intel FPGA IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Intel and sold by 
// Intel or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


`timescale 1 ns / 1 ns

import verbosity_pkg::*;
import avalon_mm_pkg::*;

module nios_hps_system_hps_0_hps_io_border
(
   output wire [ 28:  0] gpio_loanio_loanio0_i,
   input  wire [ 28:  0] gpio_loanio_loanio0_oe,
   input  wire [ 28:  0] gpio_loanio_loanio0_o,
   output wire [ 28:  0] gpio_loanio_loanio1_i,
   input  wire [ 28:  0] gpio_loanio_loanio1_oe,
   input  wire [ 28:  0] gpio_loanio_loanio1_o,
   output wire [  8:  0] gpio_loanio_loanio2_i,
   input  wire [  8:  0] gpio_loanio_loanio2_oe,
   input  wire [  8:  0] gpio_loanio_loanio2_o,
   output wire [ 14:  0] mem_a,
   output wire [  2:  0] mem_ba,
   output wire [  0:  0] mem_ck,
   output wire [  0:  0] mem_ck_n,
   output wire [  0:  0] mem_cke,
   output wire [  0:  0] mem_cs_n,
   output wire [  0:  0] mem_ras_n,
   output wire [  0:  0] mem_cas_n,
   output wire [  0:  0] mem_we_n,
   output wire [  0:  0] mem_reset_n,
   inout  wire [ 31:  0] mem_dq,
   inout  wire [  3:  0] mem_dqs,
   inout  wire [  3:  0] mem_dqs_n,
   output wire [  0:  0] mem_odt,
   output wire [  3:  0] mem_dm,
   input  wire [  0:  0] oct_rzqin,
   inout  wire [  0:  0] hps_io_sdio_inst_CMD,
   inout  wire [  0:  0] hps_io_sdio_inst_D0,
   inout  wire [  0:  0] hps_io_sdio_inst_D1,
   output wire [  0:  0] hps_io_sdio_inst_CLK,
   inout  wire [  0:  0] hps_io_sdio_inst_D2,
   inout  wire [  0:  0] hps_io_sdio_inst_D3,
   inout  wire [  0:  0] hps_io_gpio_inst_LOANIO49,
   inout  wire [  0:  0] hps_io_gpio_inst_LOANIO50,
   inout  wire [  0:  0] hps_io_gpio_inst_LOANIO55,
   inout  wire [  0:  0] hps_io_gpio_inst_LOANIO56
);




   nios_hps_system_hps_0_hps_io_border_gpio_loanio gpio_loanio_inst (
      .sig_gpio_loanio_loanio1_i(gpio_loanio_loanio1_i),
      .sig_gpio_loanio_loanio1_oe(gpio_loanio_loanio1_oe),
      .sig_gpio_loanio_loanio2_i(gpio_loanio_loanio2_i),
      .sig_gpio_loanio_loanio0_oe(gpio_loanio_loanio0_oe),
      .sig_gpio_loanio_loanio0_o(gpio_loanio_loanio0_o),
      .sig_gpio_loanio_loanio1_o(gpio_loanio_loanio1_o),
      .sig_gpio_loanio_loanio0_i(gpio_loanio_loanio0_i),
      .sig_gpio_loanio_loanio2_oe(gpio_loanio_loanio2_oe),
      .sig_gpio_loanio_loanio2_o(gpio_loanio_loanio2_o)
   );

   nios_hps_system_hps_0_hps_io_border_hps_io hps_io_inst (
      .sig_hps_io_gpio_inst_LOANIO56(hps_io_gpio_inst_LOANIO56),
      .sig_hps_io_gpio_inst_LOANIO55(hps_io_gpio_inst_LOANIO55),
      .sig_hps_io_sdio_inst_CMD(hps_io_sdio_inst_CMD),
      .sig_hps_io_sdio_inst_CLK(hps_io_sdio_inst_CLK),
      .sig_hps_io_gpio_inst_LOANIO49(hps_io_gpio_inst_LOANIO49),
      .sig_hps_io_sdio_inst_D3(hps_io_sdio_inst_D3),
      .sig_hps_io_gpio_inst_LOANIO50(hps_io_gpio_inst_LOANIO50),
      .sig_hps_io_sdio_inst_D2(hps_io_sdio_inst_D2),
      .sig_hps_io_sdio_inst_D1(hps_io_sdio_inst_D1),
      .sig_hps_io_sdio_inst_D0(hps_io_sdio_inst_D0)
   );

   nios_hps_system_hps_0_hps_io_border_memory memory_inst (
      .sig_mem_odt(mem_odt),
      .sig_mem_dq(mem_dq),
      .sig_mem_ras_n(mem_ras_n),
      .sig_mem_dqs_n(mem_dqs_n),
      .sig_mem_dqs(mem_dqs),
      .sig_mem_dm(mem_dm),
      .sig_mem_we_n(mem_we_n),
      .sig_mem_cas_n(mem_cas_n),
      .sig_mem_ba(mem_ba),
      .sig_mem_a(mem_a),
      .sig_mem_cs_n(mem_cs_n),
      .sig_mem_cke(mem_cke),
      .sig_mem_ck(mem_ck),
      .sig_oct_rzqin(oct_rzqin),
      .sig_mem_reset_n(mem_reset_n),
      .sig_mem_ck_n(mem_ck_n)
   );

endmodule 

