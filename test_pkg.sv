package test_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "apb_config.sv"
  `include "spi_agt_cfg.sv"
  `include "env_config.sv"

  `include "apb_txn.sv"
  `include "spi_txn.sv"

  `include "apb_seqr.sv"
  `include "spi_seqr.sv"

  `include "apb_seqs.sv"
  `include "spi_seqs.sv"

  `include "apb_drv.sv"
  `include "apb_mon.sv"
  `include "spi_drv.sv"
  `include "spi_mon.sv"

  `include "apb_agt.sv"
  `include "spi_agt.sv"

  `include "apb_agt_top.sv"
  `include "spi_agt_top.sv"

  `include "scoreboard.sv"

  `include "env.sv"

  `include "test.sv"

endpackage
