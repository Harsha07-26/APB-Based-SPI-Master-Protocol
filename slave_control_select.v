`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.02.2026 09:31:47
// Design Name: 
// Module Name: slave_control_select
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

module slave_control_select(
input PCLK,
input PRESET_n,
input mstr,
input spiswai,
input [1:0]spi_mode,
input send_data,
input [11:0]BaudRateDivisor,
output reg receive_data,
output reg ss,
output tip
    );
reg [15:0]count;
reg rcv;
wire [15:0]target;

assign target=16*(BaudRateDivisor/2);
assign tip=~ss;

always @(posedge PCLK or negedge PRESET_n)
      begin
        if(!PRESET_n)
           receive_data<=1'b0;
        else
           receive_data<=rcv;
      end
 
 always @(posedge PCLK or negedge PRESET_n)
        begin
          if(!PRESET_n)
            rcv<=1'b0;
          else if(!spiswai && (spi_mode==2'b00 || spi_mode==2'b01) && mstr)
              begin
                 if(send_data)
                    rcv<=1'b0;
                 else
                    begin
                      if(count==target-1'b1)
                         rcv<='b1;
                      else
                         rcv<=1'b0;
                    end                               
              end
         else
            rcv<=1'b0;
        end
 
  always @(posedge PCLK or negedge PRESET_n)
        begin
          if(!PRESET_n)
            ss<=1'b1;
          else if(~spiswai && (spi_mode==2'b00 || spi_mode==2'b01) && mstr)
              begin
                 if(send_data)
                    ss<=1'b0;
                 else if(count<target-1'b1)
                     ss<=1'b0;
                 else
                     ss<=1'b1;
              end
          else
            ss<=1'b1;
       end
always @(posedge PCLK or negedge PRESET_n)
       begin
         if(!PRESET_n)
            count<=16'hffff;
         else if(!spiswai && (spi_mode==2'b00 || spi_mode==2'b01) && mstr)
            begin
              if(send_data)
                 count<=16'b0;
              else if(count<target-1'b1)
                 count<=count+1'b1;
              else
                 count<=16'hffff;
            end
        else
          count<=16'hffff;
      end
                          
                 
                                       
                                                       
endmodule

