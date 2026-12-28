class spi_agt extends uvm_agent;

  `uvm_component_utils(spi_agt)

spi_drv drvh;
spi_mon monh;
spi_seqr seqrh;

spi_agt_cfg s_cfg;

function new(string name="spi_agt",uvm_component parent);
      super.new(name,parent);
endfunction


function void build_phase(uvm_phase phase);
  super.build_phase(phase);

if(!uvm_config_db #(spi_agt_cfg)::get(this,"","spi_agt_cfg",s_cfg))
`uvm_fatal(get_type_name(),"Check the connections brother");

monh=spi_mon::type_id::create("monh",this);


if(s_cfg.is_active)
   begin
drvh=spi_drv::type_id::create("drvh",this);

seqrh=spi_seqr::type_id::create("seqrh",this);
   end

endfunction

function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

   if(s_cfg.is_active)
    drvh.seq_item_port.connect(seqrh.seq_item_export);

endfunction

endclass
