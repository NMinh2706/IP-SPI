# Custom AXI4-Lite SPI Master IP (`spim_ip_v1_0`) trên FPGA Arty A7-35T

Repository này lưu trữ toàn bộ mã nguồn, môi trường kiểm thử, tệp đóng gói IP và báo cáo của đồ án thiết kế lõi **SPI Master** giao tiếp qua bus **AXI4-Lite**, được tích hợp với hệ thống vi xử lý mềm **MicroBlaze** để đọc nhiệt độ từ cảm biến **MAX6675** trên kit FPGA **Arty A7-35T** (XC7A35TICSG324-1L).

---

## Cấu trúc thư mục

| Thư mục / Tệp | Mô tả |
| :--- | :--- |
| **`SPIM_IP/`** | Project Vivado chứa mã nguồn RTL cốt lõi (Core IP) của khối `spi_master` (gồm `spi_clk_gen`, `spi_ctrl`, `spi_shift_tx`, `spi_shift_rx`) và tệp mô phỏng chức năng. |
| **`spim_ip_1_0/`** | Thư mục chứa gói IP hoàn chỉnh sau khi đóng gói (`spim_ip_v1_0`), hỗ trợ giao tiếp chuẩn **AXI4-Lite** với các thanh ghi `CTRL`, `TX_DATA`, `RX_DATA`, `STATUS` để tái sử dụng trong IP Repository của Vivado. |
| **`SPIM_AXI_TEST/`** | Project Vivado dùng để kiểm chứng (verify) hoạt động đọc/ghi thanh ghi AXI4-Lite và giao tiếp SPI của IP bằng **AXI VIP** (Verification IP). |
| **`TEST_SPI_MICROBLAZE/`** | Project Vivado tích hợp hệ thống phần cứng hoàn chỉnh gồm **MicroBlaze**, **AXI Interconnect**, `axi_uartlite_0` và `spim_ip_0` để tổng hợp, sinh **bitstream** và xuất tệp phần cứng (`.xsa`) cho Vitis. |
| **`Vitis_SPI_Test/`** | Workspace **Vitis** chứa mã nguồn C (`main.c`) chạy trên MicroBlaze, sử dụng tệp `.xsa` xuất từ `TEST_SPI_MICROBLAZE` để đọc dữ liệu 16-bit từ cảm biến **MAX6675** và gửi kết quả nhiệt độ lên Serial Terminal qua UART (9600 bps). |
| **`IP_SPI.pdf`** | Báo cáo chi tiết của đồ án (lý thuyết, kiến trúc phần cứng, mô phỏng, tài nguyên FPGA và kết quả thực nghiệm trên mạch thật). |

---

## Tổng quan hệ thống thực nghiệm

* **Phần cứng:** Kit FPGA Digilent Arty A7-35T + Module cảm biến nhiệt độ MAX6675 (cặp nhiệt điện loại K).
* **Công cụ phát triển:** Xilinx Vivado & Vitis 2022.2.
* **Giao tiếp:**
  * SPI Mode 0 (`CPOL = 0`, `CPHA = 0`), khung dữ liệu 16-bit, kết nối qua hàng trên cổng **Pmod JA** (`JA1`-CS, `JA3`-SO, `JA4`-SCK, `GND`, `3V3`).
  * UART: 9600 bps, 8N1 (qua cổng Micro-USB `PROG/UART`).
* **Lưu ý khi chạy Vitis:** Driver BSP của `spim_ip_0` được đặt ở chế độ `generic` để điều khiển trực tiếp thanh ghi thông qua `Xil_Out32` và `Xil_In32`.
