# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: D:\Vitis_Project\SPI_Test\SPI_MAX6675_system\_ide\scripts\systemdebugger_spi_max6675_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source D:\Vitis_Project\SPI_Test\SPI_MAX6675_system\_ide\scripts\systemdebugger_spi_max6675_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Arty A7-35T 210319B4A283A" && level==0 && jtag_device_ctx=="jsn-Arty A7-35T-210319B4A283A-0362d093-0"}
fpga -file D:/Vitis_Project/SPI_Test/SPI_MAX6675/_ide/bitstream/design_1_wrapper.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw D:/Vitis_Project/SPI_Test/design_1_wrapper_1/export/design_1_wrapper_1/hw/design_1_wrapper.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow D:/Vitis_Project/SPI_Test/SPI_MAX6675/Debug/SPI_MAX6675.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
