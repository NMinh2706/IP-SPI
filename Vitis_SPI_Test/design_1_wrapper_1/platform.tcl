# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\Vitis_Project\SPI_Test\design_1_wrapper_1\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\Vitis_Project\SPI_Test\design_1_wrapper_1\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {design_1_wrapper_1}\
-hw {D:\Vivado Project\TEST_SPI_MICROBLAZE\design_1_wrapper.xsa}\
-out {D:/Vitis_Project/SPI_Test}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {design_1_wrapper_1}
platform generate -quick
catch {platform remove design_1_wrapper}
platform clean
bsp reload
bsp setdriver -ip spim_ip_0 -driver generic -ver 3.0 3.1
bsp write
bsp reload
catch {bsp regenerate}
platform generate
