class spi_seqs extends uvm_sequence #(spi_txn);

  `uvm_object_utils(spi_seqs)

function new(string name="spi_seqs");
   super.new(name);
endfunction

endclass


class spi_cpol0_cpha0_lsb extends spi_seqs;

  `uvm_object_utils(spi_cpol0_cpha0_lsb)

function new(string name="spi_cpol0_cpha0_lsb");
   super.new(name);
endfunction

task body();
super.body();
    repeat(1)

     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass

class spi_cpol0_cpha1_lsb extends spi_seqs;

  `uvm_object_utils(spi_cpol0_cpha1_lsb)

function new(string name="spi_cpol0_cpha1_lsb");
   super.new(name);
endfunction


task body();
super.body();
    repeat(1)

     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass

class spi_cpol1_cpha0_lsb extends spi_seqs;

  `uvm_object_utils(spi_cpol1_cpha0_lsb)

function new(string name="spi_cpol1_cpha0_lsb");
   super.new(name);
endfunction

task body();
super.body();
    repeat(1)

     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass


class spi_cpol1_cpha1_lsb extends spi_seqs;

  `uvm_object_utils(spi_cpol1_cpha1_lsb)

function new(string name="spi_cpol1_cpha1_lsb");
   super.new(name);
endfunction

task body();
super.body();
    repeat(1)

     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass

//-----------------------msb-----------------

class spi_cpol0_cpha0_msb extends spi_seqs;

  `uvm_object_utils(spi_cpol0_cpha0_msb)

function new(string name="spi_cpol0_cpha0_msb");
   super.new(name);
endfunction

task body();
super.body();
    repeat(1)

     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass

class spi_cpol0_cpha1_msb extends spi_seqs;

  `uvm_object_utils(spi_cpol0_cpha1_msb)

function new(string name="spi_cpol0_cpha1_msb");
   super.new(name);
endfunction

task body();
   super.body();
    repeat(1)
     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass


class spi_cpol1_cpha0_msb extends spi_seqs;

  `uvm_object_utils(spi_cpol1_cpha0_msb)

function new(string name="spi_cpol1_cpha0_msb");
   super.new(name);
endfunction

task body();
  super.body();
   repeat(1)
     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass

class spi_cpol1_cpha1_msb extends spi_seqs;

  `uvm_object_utils(spi_cpol1_cpha1_msb)

function new(string name="spi_cpol1_cpha1_msb");
   super.new(name);
endfunction

task body();
   super.body();
    repeat(1)
     begin
       req=spi_txn::type_id::create("req");
       start_item(req);
       assert(req.randomize());
       finish_item(req);
     end

endtask

endclass
