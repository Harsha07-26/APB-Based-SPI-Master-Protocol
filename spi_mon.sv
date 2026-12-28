class spi_mon extends uvm_monitor;

 `uvm_component_utils(spi_mon)
  spi_agt_cfg spi_cfg;

  uvm_analysis_port #(spi_txn) monitor_port;

  virtual spi_intf.SPI_MON_MP spi_if;

  bit [7:0] ctrl;
  bit cpha;
  bit cpol;
  bit lsbfe;

  function new(string name="spi_mon",uvm_component parent);
      super.new(name,parent);
      monitor_port=new("monitor_port",this);
  endfunction

function void build_phase(uvm_phase phase);
   super.build_phase(phase);
if(!uvm_config_db #(spi_agt_cfg) :: get(this,"","spi_agt_cfg",spi_cfg))
                `uvm_fatal(get_type_name(),"error while getting the spi_config")
endfunction

function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    spi_if=spi_cfg.spi_if;
endfunction

task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever
       collect_data();
endtask


task collect_data();
  spi_txn txn;
  int bit_idx;
  txn=spi_txn::type_id::create("txn");

if(!uvm_config_db #(bit [7:0]) :: get(this,"","bit[7:0]",ctrl))
                `uvm_fatal(get_type_name(),"cannot get ctrl")

     cpha=ctrl[2];
     cpol=ctrl[3];
     lsbfe=ctrl[0];

`uvm_info(get_type_name(),$sformatf("SPI MONITOR ctrl=%b",ctrl),UVM_LOW)

wait(!spi_if.spi_mon_cb.ss)

  for(int i=0;i<8;i++)
    begin
        bit_idx=lsbfe?i:(7-i);
         //sampling edge
         if(cpha^cpol)
          @(negedge spi_if.spi_mon_cb.sclk);
         else
          @(posedge spi_if.spi_mon_cb.sclk);

    txn.miso[bit_idx]=spi_if.spi_mon_cb.miso;
    txn.mosi[bit_idx]=spi_if.spi_mon_cb.mosi;
    txn.ss=spi_if.spi_mon_cb.ss;
    end


`uvm_info(get_type_name(),$sformatf("transaction received from spi slave:\n%s",txn.sprint()),UVM_LOW)


monitor_port.write(txn);
spi_cfg.spi_mon_rcvd_txn_cnt++;

@(spi_if.spi_mon_cb);

endtask
endclass
                                