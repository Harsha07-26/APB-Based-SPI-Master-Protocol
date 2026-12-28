`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.02.2026 08:51:39
// Design Name: 
// Module Name: APB_slave_interface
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



module APB_slave_interface(

input PCLK,
input PRESET_n,
input [2:0]PADDR,
input PWRITE,
input PSEL,
input PENABLE,
input [7:0]PWDATA,

input ss,
input [7:0]data_miso,
input receive_data,
input tip,

output reg[7:0]PRDATA,

output mstr,
output cpol,
output cpha,
output lsbfe,
output spiswai,

output [2:0]sppr,
output [2:0]spr,

output reg spi_interrupt_request,

output PREADY,
output PSLVERR,

output reg send_data,
output reg[7:0]data_mosi,

output reg[1:0]spi_mode
);

// SPI internal registers

reg [7:0]SPI_CR_1;
reg [7:0]SPI_CR_2;
reg [7:0]SPI_BR;
reg [7:0]SPI_SR;
reg [7:0]SPI_DR;
wire spie,spe,sptie,ssoe;
wire modfen;
reg spif,sptef;
wire modf;

wire wr_enb,rd_enb;

reg [1:0]ps,ns;

localparam IDLE   = 2'b00,
           SETUP  = 2'b01,
           ENABLE = 2'b10;
reg [1:0]next_mode;

localparam RUN  = 2'b00,
           WAIT = 2'b01,
           STOP = 2'b10;
// APB STATE REGISTER
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        ps <= IDLE;
    else
        ps <= ns;
end
// APB NEXT STATE
always @(*)
begin
    case(ps)

    IDLE:
        if(PSEL && !PENABLE)
            ns = SETUP;
        else
            ns = IDLE;

    SETUP:
        if(PSEL && PENABLE)
            ns = ENABLE;
        else
            ns = IDLE;

    ENABLE:
        if(PSEL)
            ns = SETUP;
        else
            ns = IDLE;

    default:
        ns = IDLE;

    endcase
end
// APB CONTROL SIGNALS
assign wr_enb = (ps == ENABLE) && PWRITE;
assign rd_enb = (ps == ENABLE) && !PWRITE;

assign PREADY = (ps == ENABLE);

assign PSLVERR = (ps == ENABLE) && tip;
// SPI MODE FSM REGISTER
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        spi_mode <= RUN;
    else
        spi_mode <= next_mode;
end
// SPI MODE FSM LOGIC
always @(*)
begin
    case(spi_mode)

    RUN:
        if(!spe)
            next_mode = WAIT;
        else
            next_mode = RUN;

    WAIT:
        if(spiswai)
            next_mode = STOP;
        else if(spe)
            next_mode = RUN;
        else
            next_mode = WAIT;

    STOP:
        if(!spiswai)
            next_mode = WAIT;
        else if(spe)
            next_mode = RUN;
        else
            next_mode = STOP;

    default:
        next_mode = RUN;

    endcase
end
// CONTROL REGISTER 1
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        SPI_CR_1 <= 8'h04;

    else if(wr_enb && PADDR==3'b000)
        SPI_CR_1 <= PWDATA;
end
// CONTROL REGISTER 2
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        SPI_CR_2 <= 0;

    else if(wr_enb && PADDR==3'b001)
        SPI_CR_2 <= PWDATA;
end
// BAUD RATE REGISTER
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        SPI_BR <= 0;

    else if(wr_enb && PADDR==3'b010)
        SPI_BR <= PWDATA;
end
// DATA REGISTER
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        SPI_DR <= 0;

    else if(wr_enb && PADDR==3'b101)
        SPI_DR <= PWDATA;

    else if(receive_data)
        SPI_DR <= data_miso;
end
// MOSI DATA OUTPUt
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        data_mosi <= 0;

    else if(wr_enb && PADDR==3'b101)
        data_mosi <= PWDATA;
end
// SEND DATA SIGNAL
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        send_data <= 0;

    else if(wr_enb && PADDR==3'b101)
        send_data <= 1;

    else
        send_data <= 0;
end
// STATUS FLAGS
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        spif <= 0;
    else
        spif <= receive_data;
end

always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        sptef <= 1;
    else
        sptef <= !send_data;
end

assign modfen = SPI_CR_2[4];
assign modf = (!ss && mstr && modfen && !ssoe);
// STATUS REGISTER UPDATE
always @(posedge PCLK or negedge PRESET_n)
begin
    if(!PRESET_n)
        SPI_SR <= 0;
    else
        SPI_SR <= {spif,1'b0,sptef,modf,4'b0};
end
// READ LOGIC
always @(*)
begin
    if(rd_enb)
    begin
        case(PADDR)

        3'b000: PRDATA = SPI_CR_1;
        3'b001: PRDATA = SPI_CR_2;
        3'b010: PRDATA = SPI_BR;
        3'b011: PRDATA = SPI_SR;
        3'b101: PRDATA = SPI_DR;

        default: PRDATA = 0;

        endcase
    end
    else
        PRDATA = 0;
end
// INTERRUPT LOGIC
always @(*)
begin
    if(!spie && !sptie)
        spi_interrupt_request = 0;

    else if(spie && !sptie)
        spi_interrupt_request = spif | modf;

    else if(!spie && sptie)
        spi_interrupt_request = sptef;

    else
        spi_interrupt_request = spif | sptef | modf;
end
// BIT EXTRACTION
assign spie    = SPI_CR_1[7];
assign spe     = SPI_CR_1[6];
assign sptie   = SPI_CR_1[5];
assign mstr    = SPI_CR_1[4];
assign cpol    = SPI_CR_1[3];
assign cpha    = SPI_CR_1[2];
assign ssoe    = SPI_CR_1[1];
assign lsbfe   = SPI_CR_1[0];

assign spiswai = SPI_CR_2[1];

assign sppr = SPI_BR[6:4];
assign spr  = SPI_BR[2:0];

endmodule


