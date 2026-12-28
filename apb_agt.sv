class apb_agt extends uvm_agent;


   `uvm_component_utils(apb_agt)

apb_drv drvh;
apb_mon monh;
apb_seqr seqrh;

apb_config e_cfg;


function new(string name="apb_agt",uvm_component parent);
   super.new(name,parent);
endfunction


function void build_phase(uvm_phase phase);
    super.build_phase(phase);
if(!uvm_config_db #(apb_config)::get(this,"","apb_config",e_cfg))
 `uvm_fatal(get_type_name(),"Check the connections brother");

monh=apb_mon::type_id::create("monh",this);


if(e_cfg.is_active==UVM_ACTIVE)
   begin

drvh=apb_drv::type_id::create("drvh",this);

seqrh=apb_seqr::type_id::create("seqrh",this);


end

endfunction

function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);

if(e_cfg.is_active==UVM_ACTIVE)
   drvh.seq_item_port.connect(seqrh.seq_item_export);
endfunction


endclass
