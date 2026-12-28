class spi_agt_cfg extends uvm_object;

        `uvm_object_utils(spi_agt_cfg)

        virtual spi_intf spi_if;

        int spi_mon_rcvd_txn_cnt;

        uvm_active_passive_enum is_active = UVM_ACTIVE ;

        function new(string name="spi_agt_cfg");
                super.new(name);
        endfunction
endclass
