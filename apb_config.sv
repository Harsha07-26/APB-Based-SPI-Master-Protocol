class apb_config  extends uvm_object;


        `uvm_object_utils(apb_config)

        uvm_active_passive_enum is_active = UVM_ACTIVE;
        virtual apb_intf apb_if;

int apb_drv_sent_txn_cnt;
  int apb_mon_rcvd_txn_cnt;


        function new(string name="apb_config");
                super.new(name);
        endfunction
endclass
