#include <stdio.h>
#include "xil_printf.h"
#include "xil_io.h"
#include "xparameters.h"
#include "sleep.h"


#define SPIM_BASE   XPAR_SPIM_IP_0_S_AXI_BASEADDR

#define REG_CTRL    (SPIM_BASE + 0x00)
#define REG_TX_DATA (SPIM_BASE + 0x04)
#define REG_RX_DATA (SPIM_BASE + 0x08)
#define REG_STATUS  (SPIM_BASE + 0x0C)

static u16 spim_read_16bit(void) {
    // 1. Ghi du lieu gia de kich hoat phat 16 xung SCLK
    Xil_Out32(REG_TX_DATA, 0x0000);

    // 2. Ghi CTRL: Mode 0 (CPOL=0, CPHA=0), slave 0, START=1
    Xil_Out32(REG_CTRL, 0x00000001);

    // 3. Polling bit DONE (bit 1) trong thanh ghi STATUS
    while ((Xil_In32(REG_STATUS) & 0x02) == 0) {
        // Cho SPI truyen nhan xong 16 bit
    }

    // 4. Doc 16 bit du lieu thu ve tu MAX6675
    return (u16)(Xil_In32(REG_RX_DATA) & 0xFFFF);
}

int main() {

    xil_printf("=== Bat dau doc cam bien MAX6675 qua spim_ip ===\r\n");

    while (1) {
        u16 raw = spim_read_16bit();

        // Bit 2 = 1 nghia la chua cam hoac bi dut dau do cap nhiet dien
        if (raw & 0x0004) {
            xil_printf("RAW = 0x%04X -> LOI: Chua ket noi dau do!\r\n", raw);
        } else {
            // 12 bit nhiet do nam o [14:3], do phan giai 0.25 do C
            u16 temp_raw = (raw >> 3) & 0x0FFF;
            int temp_int = temp_raw / 4;
            int temp_dec = (temp_raw % 4) * 25;
            xil_printf("RAW = 0x%04X -> Nhiet do: %d.%02d C\r\n", raw, temp_int, temp_dec);
        }

        sleep(1); // MAX6675 can toi thieu ~220 ms de chuyen doi xong
    }

    return 0;
}
