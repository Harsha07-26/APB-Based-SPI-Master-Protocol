class env extends uvm_env;

  `uvm_component_utils(env)

  apb_agt_top  apb_agt_toph;
  spi_agt_top  spi_agt_toph;
  scoreboard   sb;

  env_config m_cfg;

  function new(string name = "env", uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db #(env_config)::get(this, "", "env_config", m_cfg))
      `uvm_fatal(get_type_name(), "Cannot get env_config from uvm_config_db")

    uvm_config_db #(apb_config)::set(this, "apb_agt_toph.*", "apb_config",     m_cfg.apb_cfg);

    uvm_config_db #(spi_agt_cfg)::set(this, "spi_agt_toph.*", "spi_agent_config", m_cfg.spi_cfg);
    uvm_config_db #(spi_agt_cfg)::set(this, "spi_agt_toph.*", "spi_agt_cfg",      m_cfg.spi_cfg);

    uvm_config_db #(env_config)::set(this, "sb", "env_config", m_cfg);

    apb_agt_toph = apb_agt_top::type_id::create("apb_agt_toph", this);
    spi_agt_toph = spi_agt_top::type_id::create("spi_agt_toph", this);

    if (m_cfg.has_scoreboard)
      sb = scoreboard::type_id::create("sb", this);

  endfunction : build_phase

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    if (m_cfg.has_scoreboard) begin
      apb_agt_toph.apb_agth.monh.monitor_port.connect(sb.fifo_apb[0].analysis_export);
      spi_agt_toph.spi_agth.monh.monitor_port.connect(sb.fifo_spi[0].analysis_export);
    end

  endfunction : connect_phase

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
 uvm_top.print_topology();
  endfunction : end_of_elaboration_phase

endclass