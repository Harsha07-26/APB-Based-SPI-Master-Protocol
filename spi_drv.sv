class spi_drv extends uvm_driver #(spi_txn);

   `uvm_component_utils(spi_drv)

   // Configuration object
   spi_agt_cfg spi_cfg;

   // Virtual interface handle
   virtual spi_intf.SPI_DRV_MP spi_if;

   // Control register
   bit [7:0] ctrl;

   // Clock phase bit
   bit cpha;

   // Clock polarity bit
   bit cpol;

   // LSB/MSB selection bit
   bit lsbfe;


   // Constructor
   function new(string name="spi_drv",uvm_component parent);

      // Call parent constructor
      super.new(name,parent);

   endfunction


   // Build phase
   function void build_phase(uvm_phase phase);

      // Call parent build phase
      super.build_phase(phase);

      // Get agent configuration from config DB
      if(!uvm_config_db #(spi_agt_cfg)::get (this, "", "spi_agt_cfg", spi_cfg))

      // Stop simulation if config not found
      `uvm_fatal(get_type_name(), "Cannot get spi_cfg")

   endfunction
 // Connect phase
   function void connect_phase(uvm_phase phase);

      // Connect virtual interface
      spi_if=spi_cfg.spi_if;

   endfunction


   // Run phase
   task run_phase(uvm_phase phase);

      // Run forever
      forever begin

         // Get transaction from sequencer
         seq_item_port.get_next_item(req);

         // Drive transaction to DUT
         drive_to_dut(req);

         // Notify transaction completed
         seq_item_port.item_done();

      end

   endtask


  // Task to drive SPI signals
   task drive_to_dut(spi_txn txn);

      // Get control register value
      if(!uvm_config_db #(bit[7:0])::get( this, "", "bit[7:0]", ctrl))

      // Stop if control register missing
      `uvm_fatal(get_type_name(), "Cannot get ctrl")


      // Extract CPHA bit
      cpha=ctrl[2];

      // Extract CPOL bit
      cpol=ctrl[3];

      // Extract LSB selection bit
      lsbfe=ctrl[0];


      // Wait until slave selected
      wait(!spi_if.spi_drv_cb.ss);


      // Drive first bit immediately for CPHA=0
      if(!cpha)

      spi_if.spi_drv_cb.miso<=txn.miso[lsbfe ? 0 : 7];


      // Drive remaining bits
      for(int i=(cpha?0:1);i<8;i++)
        begin


         // Wait for positive edge
         if(cpha^cpol)

            @(posedge spi_if.spi_drv_cb.sclk);

         // Wait for negative edge
         else

            @(negedge spi_if.spi_drv_cb.sclk);


         // Drive data based on MSB/LSB mode
         spi_if.spi_drv_cb.miso<=txn.miso[lsbfe ? i:(7-i)];

      end

   endtask

endclass
                             