`timescale 1ns / 1ps

import axi_vip_pkg::*;
import design_1_axi_vip_0_0_pkg::*;

module tb_spim_axi;

    reg        sys_clock = 0;
    reg        reset     = 0;         
    reg        spi_miso_0 = 0;
    wire       spi_mosi_0, spi_sclk_0;
    wire [0:0] spi_cs_n_0;

    always #5 sys_clock = ~sys_clock;  

    design_1_wrapper DUT (
        .reset      (reset),
        .sys_clock  (sys_clock),
        .spi_miso_0 (spi_miso_0),
        .spi_mosi_0 (spi_mosi_0),
        .spi_sclk_0 (spi_sclk_0),
        .spi_cs_n_0 (spi_cs_n_0)
    );

    localparam [15:0] SLAVE_WORD = 16'h3C96;   
    localparam [15:0] MASTER_WORD = 16'hA5C3;  
    reg [15:0] slave_rx = 16'h0000;
    integer i;

    always begin
        @(negedge spi_cs_n_0[0]);
        for (i = 15; i >= 0; i = i - 1) begin
            spi_miso_0 = SLAVE_WORD[i];         
            @(posedge spi_sclk_0);
            slave_rx[i] = spi_mosi_0;            
            @(negedge spi_sclk_0);               
        end
        @(posedge spi_cs_n_0[0]);
        spi_miso_0 = 0;
    end

   
    design_1_axi_vip_0_0_mst_t mst_agent;

    xil_axi_prot_t  prot = 0;
    xil_axi_resp_t  resp;
    bit [31:0]      rdata;
    integer         tries;

    localparam ADDR_CTRL   = 32'h00;
    localparam ADDR_TX     = 32'h04;
    localparam ADDR_RX     = 32'h08;
    localparam ADDR_STATUS = 32'h0C;

    initial begin
        
        reset = 0;
        #200;
        reset = 1;
        #20000;                                  

        mst_agent = new("master vip agent", DUT.design_1_i.axi_vip_0.inst.IF);
        mst_agent.start_master();


        mst_agent.AXI4LITE_WRITE_BURST(ADDR_TX, prot, {16'h0000, MASTER_WORD}, resp);
        $display("[%0t] Ghi TXDATA = %h", $time, MASTER_WORD);

       
        mst_agent.AXI4LITE_WRITE_BURST(ADDR_CTRL, prot, 32'h0000_0001, resp);
        $display("[%0t] Ghi CTRL (start)", $time);

        
        tries = 0;
        rdata = 0;
        while (rdata[1] == 1'b0 && tries < 2000) begin
            mst_agent.AXI4LITE_READ_BURST(ADDR_STATUS, prot, rdata, resp);
            tries = tries + 1;
        end
        $display("[%0t] STATUS = %h (sau %0d lan doc)", $time, rdata, tries);


        mst_agent.AXI4LITE_READ_BURST(ADDR_RX, prot, rdata, resp);
        $display("[%0t] RXDATA = %h", $time, rdata[15:0]);

        if (rdata[15:0] == SLAVE_WORD)
            $display("PASS: master doc dung %h tu slave", SLAVE_WORD);
        else
            $display("LOI: RXDATA = %h, mong doi %h", rdata[15:0], SLAVE_WORD);

        if (slave_rx == MASTER_WORD)
            $display("PASS: slave nhan dung %h tu master", MASTER_WORD);
        else
            $display("LOI: slave nhan %h, mong doi %h", slave_rx, MASTER_WORD);

        $finish;
    end

endmodule