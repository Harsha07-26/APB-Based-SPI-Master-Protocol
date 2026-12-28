`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.02.2026 16:57:31
// Design Name: 
// Module Name: SPI_BaudRateGenerator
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
module SPI_BaudRateGenerator(
input PCLK,
input PRESET_n,
input [1:0]spi_mode,
input spiswai,
input [2:0]sppr,
input [2:0]spr,
input cpol,
input cpha,
input ss,
output reg sclk,
output reg miso_receive_sclk,
output reg miso_receive_sclk0,
output reg mosi_send_sclk,
output reg mosi_send_sclk0,
output [11:0]BaudRateDivisor
);

wire pre_sclk;
reg [11:0]count;

assign pre_sclk = (cpol) ? 1'b1 : 1'b0;
assign BaudRateDivisor = ((sppr + 1'b1) * (1 << (spr + 1'b1)));

//---- SCLK Generator ----
always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n)
        sclk <= pre_sclk;
    else if(!ss && !spiswai && (spi_mode==2'b00 || spi_mode==2'b01)) begin
        if(count == (BaudRateDivisor/2) - 1'b1)
            sclk <= ~sclk;
        else
            sclk <= sclk;
    end else
        sclk <= pre_sclk;
end

//---- Counter ----
always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n)
        count <= 12'b0;
    else if(!ss && !spiswai && (spi_mode==2'b00 || spi_mode==2'b01)) begin
        if(count == (BaudRateDivisor/2) - 1'b1)
            count <= 12'b0;
        else
            count <= count + 1'b1;
    end else
        count <= 12'b0;
end

//---- MISO Receive Strobe ----

always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n) begin
        miso_receive_sclk  <= 1'b0;
        miso_receive_sclk0 <= 1'b0;
    end
    else if((!cpol && cpha) || (cpol && !cpha)) begin
        // Falling edge sample
        if(sclk) begin
            if(count == (BaudRateDivisor/2) - 1'b1)
                miso_receive_sclk0 <= 1'b1;
            else
                miso_receive_sclk0 <= 1'b0;
        end else
            miso_receive_sclk0 <= 1'b0;
    end
    else begin
        // Rising edge sample
        if(!sclk) begin
            if(count == (BaudRateDivisor/2) - 1'b1)
                miso_receive_sclk <= 1'b1;
            else
                miso_receive_sclk <= 1'b0;
        end else
            miso_receive_sclk <= 1'b0;
    end
end

//---- MOSI Send Strobe ----

always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n) begin
        mosi_send_sclk  <= 1'b0;
        mosi_send_sclk0 <= 1'b0;
    end
    else if((!cpol && cpha) || (cpol && !cpha)) begin
      
        if(!sclk) begin
            if(count == (BaudRateDivisor/2) - 2'b10)
                mosi_send_sclk0 <= 1'b1;
            else
                mosi_send_sclk0 <= 1'b0;
        end else
            mosi_send_sclk0 <= 1'b0;
    end
    else begin
       
        if(!sclk) begin
            if(count == (BaudRateDivisor/2) - 2'b10)
                mosi_send_sclk <= 1'b1;
            else
                mosi_send_sclk <= 1'b0;
        end else
            mosi_send_sclk <= 1'b0;
    end
end

endmodule
