class scoreboard extends uvm_scoreboard;

  `uvm_component_utils(scoreboard)

  // ---- FIFOs (dynamic arrays sized in build_phase) ----
  // FIX: were declared as scalars, used as arrays
  uvm_tlm_analysis_fifo #(apb_txn) fifo_apb[];
  uvm_tlm_analysis_fifo #(spi_txn) fifo_spi[];

  env_config m_cfg;

  // RAL stub – uncomment when spi_reg_block is implemented
  // spi_reg_block spi_rg_blk;

 // bit [7:0] data;

  apb_txn apb_cov_data;
  spi_txn spi_cov_data;

  apb_txn a_txn;
  spi_txn s_txn;

// int data_verified_cnt;

//  bit        reset_case;
//  bit [1:0]  low_pwr_case;
//  bit [1:0]  cntr_rg1, cntr_rg2, baud_rg, status_rg, data_rg;

  // ---- Coverage groups ----
  covergroup apb_cover_group;
    option.per_instance = 1;

    Reset  : coverpoint apb_cov_data.PRESET_n { bins rst[]   = {0, 1}; }
    Addr   : coverpoint apb_cov_data.PADDR    { bins add[]   = {0, 1, 2, 3, 5}; }
    Selx   : coverpoint apb_cov_data.PSEL     { bins sel[]   = {0, 1}; }
    Enable : coverpoint apb_cov_data.PENABLE  { bins enb[]   = {0, 1}; }
    Write  : coverpoint apb_cov_data.PWRITE   { bins wrt[]   = {0, 1}; }
    Ready  : coverpoint apb_cov_data.PREADY   { bins rdy[]   = {0, 1}; }
    Error  : coverpoint apb_cov_data.PSLVERR  { bins err[]   = {0, 1}; }
    Wdata  : coverpoint apb_cov_data.PWDATA   { bins wdata_low  = {[8'h00 : 8'h0f]};
                                                bins wdata_high = {[8'h1f : 8'hff]}; }
    Rdata  : coverpoint apb_cov_data.PRDATA   { bins rdata_low  = {[8'h00 : 8'h0f]};
                                                bins rdata_high = {[8'h1f : 8'hff]}; }

    Selx_Enable       : cross Selx, Enable;
    Selx_Enable_Ready : cross Selx, Enable, Ready;
  endgroup


 covergroup spi_cover_group;
    option.per_instance = 1;

    slave_select : coverpoint spi_cov_data.ss  { bins ss[] = {0, 1}; }
    miso_data    : coverpoint spi_cov_data.miso { bins miso_low  = {[8'h00 : 8'h0f]};
                                                  bins miso_high = {[8'h1f : 8'hff]}; }
    mosi_data    : coverpoint spi_cov_data.mosi { bins mosi_low  = {[8'h00 : 8'h0f]};
                                                  bins mosi_high = {[8'h1f : 8'hff]}; }
    spi_int_req  : coverpoint spi_cov_data.spi_interrupt_request { bins inpt[] = {0, 1}; }
  endgroup


  function new(string name = "scoreboard", uvm_component parent);
    super.new(name, parent);
    // FIX: covergroup constructors must be called explicitly
    apb_cover_group = new();
    spi_cover_group = new();
  endfunction


  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db #(env_config)::get(this, "", "env_config", m_cfg))
      `uvm_fatal(get_type_name(), "Cannot get m_cfg, have you set it?")

    // FIX: dynamic array allocation
    fifo_apb = new[m_cfg.no_of_apb_agent];
    fifo_spi = new[m_cfg.no_of_spi_agent];

    foreach (fifo_apb[i])
      fifo_apb[i] = new($sformatf("fifo_apb[%0d]", i), this);

    foreach (fifo_spi[i])
      fifo_spi[i] = new($sformatf("fifo_spi[%0d]", i), this);
  endfunction


  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // spi_rg_blk = m_cfg.spi_rg_blk;  // Uncomment when RAL is ready
  endfunction
task run_phase(uvm_phase phase);
    super.run_phase(phase);

    fork
      // APB fork
      forever begin
        fifo_apb[0].get(a_txn);
        apb_cov_data = a_txn;
        apb_cover_group.sample();
        compare_data1(a_txn);
      end

      // SPI fork
      forever begin
        fifo_spi[0].get(s_txn);
        spi_cov_data = s_txn;
        spi_cover_group.sample();
        `uvm_info(get_type_name(),
          $sformatf("Scoreboard SPI txn:\n%s", s_txn.sprint()), UVM_LOW)
        compare_data(a_txn);
      end
    join
  endtask


  // ---- MOSI comparison (APB write to DR → SPI MOSI) ----
  task compare_data(apb_txn a_txn);
    wait(s_txn != null);
    wait(a_txn != null);

    if (a_txn.PWRITE && (a_txn.PADDR == 3'b101)) begin
      $display("**** Scoreboard MOSI Check ****");
      if (a_txn.PWDATA == s_txn.mosi)
        `uvm_info(get_type_name(), "MOSI data comparison PASSED", UVM_LOW)
      else
        `uvm_error(get_type_name(), "MOSI data comparison FAILED")

      `uvm_info(get_type_name(),
        $sformatf("APB txn:\n%s\nSPI txn:\n%s", a_txn.sprint(), s_txn.sprint()), UVM_LOW)
      $display("*******************************");
    end
  endtask


  // ---- MISO comparison (SPI MISO → APB read from DR) ----
  task compare_data1(apb_txn a_txn);
    wait(s_txn != null);

    if ((!a_txn.PWRITE) && (a_txn.PADDR == 3'b101)) begin
      $display("**** Scoreboard MISO Check ****");

      if (a_txn.PRDATA == s_txn.miso)
        `uvm_info(get_type_name(), "MISO data comparison PASSED", UVM_LOW)
      else
        `uvm_error(get_type_name(), "MISO data comparison FAILED")
      $display("*******************************");
    end
  endtask

endclass
                    