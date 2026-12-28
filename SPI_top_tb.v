`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.02.2026 12:57:36
// Design Name: 
// Module Name: SPI_top_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module SPI_top_tb;
    reg PCLK;
    reg PRESET_n;
    reg [2:0]PADDR;
    reg PWRITE;
    reg PSEL;
    reg PENABLE;
    reg [7:0]PWDATA;
    wire [7:0]PRDATA;
    wire PREADY;


    wire sclk;
    wire mosi;
    reg  miso;
    wire ss;

    integer i;


    SPI_top DUT (
        .PCLK(PCLK),
        .PRESET_n(PRESET_n),
        .PADDR(PADDR),
        .PWRITE(PWRITE),
        .PSEL(PSEL),
        .PENABLE(PENABLE),
        .PWDATA(PWDATA),
        .PRDATA(PRDATA),
        .PREADY(PREADY),
        .miso(miso),
        .mosi(mosi),
        .sclk(sclk),
        .ss(ss)
    );

    // Clock
    initial begin
        PCLK = 0;
        forever #5 PCLK = ~PCLK;
    end
    
    task rst();
    begin
        PRESET_n = 0;
        #20;
        PRESET_n = 1;
    end
    endtask

    task apb_write(input [3:0] addr, input [7:0] data);
    begin
        @(negedge PCLK);
        PADDR   = addr;
        PWRITE  = 1'b1;
        PSEL    = 1'b1;
        PENABLE = 1'b0;
        PWDATA  = data;

        @(negedge PCLK);
        PENABLE = 1'b1;

        wait(!PREADY);
        @(negedge PCLK);
        PSEL    = 0;
        PENABLE = 0;
		  @(negedge PCLK);


    end
    endtask

    task apb_read(input [3:0] addr);
    begin
        @(negedge PCLK);
        PADDR   = addr;
        PWRITE  = 1'b0;
        PSEL    = 1'b1;
        PENABLE = 1'b0;

        @(negedge PCLK);
        PENABLE = 1'b1;

        wait(!PREADY);
        @(negedge PCLK);
        PSEL    = 0;
        PENABLE = 0;
		  @(negedge PCLK);
    end
    endtask

    task write_miso_data(input [7:0] miso_data);
    begin
        wait(~ss);
        for(i=0; i<8; i=i+1)
        begin
            @(posedge sclk);
            miso = miso_data[i];
        end
    end
    endtask

    initial begin

        // Initialize
        PWRITE = 0;
        PSEL   = 0;
        PENABLE= 0;
        PADDR  = 0;
        PWDATA = 0;
        miso   = 0;

        rst();


        // CR1  (Master mode enable)
        apb_write(4'd0, 8'b00010000);
        apb_read(4'd0);
        // CR2
        apb_write(4'd1, 8'b11000000);
        apb_read(4'd1);

        // BAUD REGISTER
        apb_write(4'd2, 8'b00000001);
        apb_read(4'd2);

        // STATUS REGISTER
        apb_read(4'd3);
        
        // DATA REGISTER
        apb_write(4'd5, 8'b00000110);
       
        
        write_miso_data(8'b01010111);
       wait(ss == 1);          

      apb_read(4'd5);

        #5000;

        $finish;
    end



endmodule



