`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.02.2026 08:38:30
// Design Name: 
// Module Name: shift_register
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
module shift_register(
    input PCLK,
    input PRESET_n,
    input ss,
    input send_data,
    input lsbfe,
    input cpha,
    input cpol,
    input receive_data,       
    input [7:0] data_mosi,   
    input miso,               
    input miso_receive_sclk,  
    input miso_receive_sclk0, 
    input mosi_send_sclk,     
    input mosi_send_sclk0,    
    output reg mosi,
    output [7:0] data_miso
);

reg [7:0] temp_reg;
reg [7:0] shift_reg;
reg [2:0] count0, count1, count2, count3;

//DATA MISO OUTPUT
assign data_miso = receive_data ? temp_reg : 8'h00;

//SHIFT REGISTER LOAD 
always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n)
        shift_reg <= 8'h00;
    else if(send_data)
        shift_reg <= data_mosi;
end

//--- RECEIVE LOGIC ---
always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n) begin
        temp_reg <= 8'd0;
        count2   <= 3'd0;
        count3   <= 3'd7;
    end
    else if(!ss) begin
        if((!cpha && cpol) || (cpha && !cpol)) begin
            // negedge strobe
            if(lsbfe) begin
                if(miso_receive_sclk0 && count2 <= 3'd7) begin
                    temp_reg[count2] <= miso;
                    count2 <= count2 + 3'd1;
                end
            end else begin
                if(miso_receive_sclk0 && count3 >= 3'd0) begin
                    temp_reg[count3] <= miso;
                    count3 <= count3 - 3'd1;
                end
            end
        end else begin
            // posedge strobe
            if(lsbfe) begin
                if(miso_receive_sclk && count2 <= 3'd7) begin
                    temp_reg[count2] <= miso;
                    count2 <= count2 + 3'd1;
                end
            end else begin
                if(miso_receive_sclk && count3 >= 3'd0) begin
                    temp_reg[count3] <= miso;
                    count3 <= count3 - 3'd1;
                end
            end
        end
    end
    else begin
        count2 <= 3'd0;
        count3 <= 3'd7;
    end
end

//TRANSMIT LOGIC
always @(posedge PCLK or negedge PRESET_n) begin
    if(!PRESET_n) begin
        mosi   <= 1'b0;
        count0 <= 3'd0;
        count1 <= 3'd7;
    end
    else if(!ss) begin
        if((!cpha && cpol) || (cpha && !cpol)) begin
            // negedge strobe 
            if(lsbfe) begin
                if(mosi_send_sclk0 && count0 <= 3'd7) begin
                    mosi   <= shift_reg[count0];
                    count0 <= count0 + 3'd1;
                end
            end else begin
                if(mosi_send_sclk0 && count1 >= 3'd0) begin
                    mosi   <= shift_reg[count1];
                    count1 <= count1 - 3'd1;
                end
            end
        end else begin
            // posedge 
            if(lsbfe) begin
                if(mosi_send_sclk && count0 <= 3'd7) begin
                    mosi   <= shift_reg[count0];
                    count0 <= count0 + 3'd1;
                end
            end else begin
                if(mosi_send_sclk && count1 >= 3'd0) begin
                    mosi   <= shift_reg[count1];
                    count1 <= count1 - 3'd1;
                end
            end
        end
    end
    else begin
        count0 <= 3'd0;
        count1 <= 3'd7;
    end
end

endmodule
