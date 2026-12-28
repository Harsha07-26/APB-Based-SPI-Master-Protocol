class env_config extends uvm_object;

  `uvm_object_utils(env_config)

  int no_of_apb_agent = 1;
  int no_of_spi_agent = 1;

  apb_config  apb_cfg;
  spi_agt_cfg spi_cfg;

  bit has_scoreboard = 1;

  function new(string name = "env_config");
    super.new(name);
  endfunction

endclass 