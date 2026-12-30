## ===== SPI Master -> Pmod JA (Arty A7-35T) =====
## JA1 = Pin G13 -> CS_N
set_property -dict { PACKAGE_PIN G13   IOSTANDARD LVCMOS33 } [get_ports { spi_cs_n_0[0] }];

## JA2 = Pin B11 -> MOSI
set_property -dict { PACKAGE_PIN B11   IOSTANDARD LVCMOS33 } [get_ports { spi_mosi_0 }];

## JA3 = Pin A11 -> MISO
set_property -dict { PACKAGE_PIN A11   IOSTANDARD LVCMOS33 } [get_ports { spi_miso_0 }];

## JA4 = Pin D12 -> SCLK
set_property -dict { PACKAGE_PIN D12   IOSTANDARD LVCMOS33 } [get_ports { spi_sclk_0 }];