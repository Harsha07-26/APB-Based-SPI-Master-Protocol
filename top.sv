module top;

import test_pkg::*;

import uvm_pkg::*;


  logic pclk;
  initial pclk = 0;
  always #10 pclk = ~pclk;

  apb_intf apb_if (.clock(pclk));
  spi_intf spi_if (.clock(pclk));

  SPI_top DUT (
    .PCLK     (pclk),
    .PRESET_n (apb_if.PRESET_n),
    .PSEL     (apb_if.PSEL),
    .PENABLE  (apb_if.PENABLE),
    .PWRITE   (apb_if.PWRITE),
    .PADDR    (apb_if.PADDR),
    .PWDATA   (apb_if.PWDATA),
    .PRDATA   (apb_if.PRDATA),
    .PREADY   (apb_if.PREADY),
    .PSLVERR  (apb_if.PSLVERR),
    .ss       (spi_if.ss),
    .sclk     (spi_if.sclk),
    .mosi     (spi_if.mosi),
    .miso     (spi_if.miso),
    .spi_interrupt_request  (spi_if.spi_interrupt_request)
  );

  initial begin
    uvm_config_db #(virtual apb_intf)::set(null, "uvm_test_top", "apb_vif", apb_if);
    uvm_config_db #(virtual spi_intf)::set(null, "uvm_test_top", "spi_vif", spi_if);
  end

  initial begin
    run_test();
  end

endmodule
