class base_test extends uvm_test;

  `uvm_component_utils(base_test)

  env         envh;
  env_config  m_cfg;
  apb_config  apb_cfg;
  spi_agt_cfg spi_cfg;

  function new(string name = "base_test", uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    m_cfg   = env_config::type_id::create("m_cfg");
    apb_cfg = apb_config::type_id::create("apb_cfg");
    spi_cfg = spi_agt_cfg::type_id::create("spi_cfg");

    if (!uvm_config_db #(virtual apb_intf)::get(this, "", "apb_vif", apb_cfg.apb_if))
      `uvm_fatal(get_type_name(), "Cannot get apb_vif from config_db")

    if (!uvm_config_db #(virtual spi_intf)::get(this, "", "spi_vif", spi_cfg.spi_if))
      `uvm_fatal(get_type_name(), "Cannot get spi_vif from config_db")

    m_cfg.apb_cfg         = apb_cfg;
    m_cfg.spi_cfg         = spi_cfg;
    m_cfg.no_of_apb_agent = 1;
    m_cfg.no_of_spi_agent = 1;
    m_cfg.has_scoreboard  = 1;

    uvm_config_db #(env_config)::set(this, "envh", "env_config", m_cfg);

    envh = env::type_id::create("envh", this);

  endfunction : build_phase

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    `uvm_info(get_type_name(), "=== UVM Component Topology ===", UVM_NONE)
    uvm_top.print_topology();
  endfunction : end_of_elaboration_phase

 task run_apb_sequence(uvm_sequence #(apb_txn) seq_h, bit [7:0] ctrl_val);
    uvm_config_db #(bit [7:0])::set(null, "*", "bit[7:0]", ctrl_val);
    seq_h.start(envh.apb_agt_toph.apb_agth.seqrh);
  endtask : run_apb_sequence

endclass : base_test


class apb_spi_test_cpol0_cpha0_lsb1 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol0_cpha0_lsb1)

  function new(string name = "apb_spi_test_cpol0_cpha0_lsb1", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol0_cpha0_lsb1 seq_h;
    phase.raise_objection(this);
    seq_h = cpol0_cpha0_lsb1::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b11110001);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol0_cpha0_lsb1


class apb_spi_test_cpol0_cpha1_lsb1 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol0_cpha1_lsb1)

  function new(string name = "apb_spi_test_cpol0_cpha1_lsb1", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol0_cpha1_lsb1 seq_h;
    phase.raise_objection(this);
    seq_h = cpol0_cpha1_lsb1::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b10110101);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol0_cpha1_lsb1

class apb_spi_test_cpol1_cpha0_lsb1 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol1_cpha0_lsb1)

  function new(string name = "apb_spi_test_cpol1_cpha0_lsb1", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol1_cpha0_lsb1 seq_h;
    phase.raise_objection(this);
    seq_h = cpol1_cpha0_lsb1::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b00111001);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol1_cpha0_lsb1


class apb_spi_test_cpol1_cpha1_lsb1 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol1_cpha1_lsb1)

  function new(string name = "apb_spi_test_cpol1_cpha1_lsb1", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol1_cpha1_lsb1 seq_h;
    phase.raise_objection(this);
    seq_h = cpol1_cpha1_lsb1::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b10011111);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol1_cpha1_lsb1

class apb_spi_test_cpol0_cpha0_lsb0 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol0_cpha0_lsb0)

  function new(string name = "apb_spi_test_cpol0_cpha0_lsb0", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol0_cpha0_lsb0 seq_h;
    phase.raise_objection(this);
    seq_h = cpol0_cpha0_lsb0::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b00110010);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol0_cpha0_lsb0


class apb_spi_test_cpol0_cpha1_lsb0 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol0_cpha1_lsb0)

  function new(string name = "apb_spi_test_cpol0_cpha1_lsb0", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol0_cpha1_lsb0 seq_h;
    phase.raise_objection(this);
    seq_h = cpol0_cpha1_lsb0::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b10110110);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol0_cpha1_lsb0
class apb_spi_test_cpol1_cpha0_lsb0 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol1_cpha0_lsb0)

  function new(string name = "apb_spi_test_cpol1_cpha0_lsb0", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol1_cpha0_lsb0 seq_h;
    phase.raise_objection(this);
    seq_h = cpol1_cpha0_lsb0::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b01111000);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol1_cpha0_lsb0


class apb_spi_test_cpol1_cpha1_lsb0 extends base_test;

  `uvm_component_utils(apb_spi_test_cpol1_cpha1_lsb0)

  function new(string name = "apb_spi_test_cpol1_cpha1_lsb0", uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    cpol1_cpha1_lsb0 seq_h;
    phase.raise_objection(this);
    seq_h = cpol1_cpha1_lsb0::type_id::create("seq_h");
    run_apb_sequence(seq_h, 8'b10011110);
    phase.drop_objection(this);
  endtask : run_phase

endclass : apb_spi_test_cpol1_cpha1_lsb0
