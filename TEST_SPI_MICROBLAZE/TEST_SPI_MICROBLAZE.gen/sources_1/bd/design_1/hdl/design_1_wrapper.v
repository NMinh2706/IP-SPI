//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Wed Dec 30 14:27:47 2026
//Host        : LAPTOP-87M6JTUR running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (reset,
    spi_cs_n_0,
    spi_miso_0,
    spi_mosi_0,
    spi_sclk_0,
    sys_clock,
    usb_uart_rxd,
    usb_uart_txd);
  input reset;
  output [0:0]spi_cs_n_0;
  input spi_miso_0;
  output spi_mosi_0;
  output spi_sclk_0;
  input sys_clock;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire reset;
  wire [0:0]spi_cs_n_0;
  wire spi_miso_0;
  wire spi_mosi_0;
  wire spi_sclk_0;
  wire sys_clock;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  design_1 design_1_i
       (.reset(reset),
        .spi_cs_n_0(spi_cs_n_0),
        .spi_miso_0(spi_miso_0),
        .spi_mosi_0(spi_mosi_0),
        .spi_sclk_0(spi_sclk_0),
        .sys_clock(sys_clock),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
