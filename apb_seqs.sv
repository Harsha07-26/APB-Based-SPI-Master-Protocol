class apb_seqs extends uvm_sequence #(apb_txn);

   `uvm_object_utils(apb_seqs)

   env_config m_cfg;

extern function new(string name="apb_seqs");
extern task body();

endclass


function apb_seqs::new(string name="apb_seqs");
    super.new(name);
endfunction

//Task

task apb_seqs::body();
   // if(!uvm_config_db #(env_config)::get(null,"*", "env_config", m_cfg))
     //`uvm_fatal(get_type_name(), "cannot get m_cfg from uvm_config_db. have set it?")
endtask
//--------01--------------------------cpol0_cpha0_lasb1--------------------------------------
class cpol0_cpha0_lsb1 extends apb_seqs;

     `uvm_object_utils(cpol0_cpha0_lsb1)

bit [7:0] ctrl;

extern function new(string name="cpol0_cpha0_lsb1");
extern task body();

endclass

function cpol0_cpha0_lsb1::new(string name="cpol0_cpha0_lsb1");
           super.new(name);
endfunction

task cpol0_cpha0_lsb1::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b11110001;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b00000000;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00010001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b00110110;});
       finish_item(req);
   end
endtask
//------02---------------------------------cpol0_cpha1_lasb1---------------------------------------
class cpol0_cpha1_lsb1 extends apb_seqs;

     `uvm_object_utils(cpol0_cpha1_lsb1)

bit [7:0] ctrl;

extern function new(string name="cpol0_cpha1_lsb1");
extern task body();

endclass

function cpol0_cpha1_lsb1::new(string name="cpol0_cpha1_lsb1");
           super.new(name);
endfunction

task cpol0_cpha1_lsb1::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b10110101;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b11000011;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00000000;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b11110010;});
       finish_item(req);
   end
endtask

//----03------------------------------cpol1_cpha0_lasb1----------------------------------------
class cpol1_cpha0_lsb1 extends apb_seqs;

     `uvm_object_utils(cpol1_cpha0_lsb1)

bit [7:0] ctrl;

extern function new(string name="cpol1_cpha0_lsb1");
extern task body();

endclass

function cpol1_cpha0_lsb1::new(string name="cpol1_cpha0_lsb1");
           super.new(name);
endfunction

task cpol1_cpha0_lsb1::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b00111001;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b00101000;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00110101;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b00010110;});
       finish_item(req);
   end
endtask
//---04------------------------cpol1_cpha1_lasb1---------------------------------------
class cpol1_cpha1_lsb1 extends apb_seqs;

     `uvm_object_utils(cpol1_cpha1_lsb1)

bit [7:0] ctrl;

extern function new(string name="cpol1_cpha1_lsb1");
extern task body();

endclass

function cpol1_cpha1_lsb1::new(string name="cpol1_cpha1_lsb1");
           super.new(name);
endfunction

task cpol1_cpha1_lsb1::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b10011111;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b01001110;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00010001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b10110110;});
       finish_item(req);
   end
endtask
//-----05---------------------------------cpol0_cpha0_lasb0------------------------------
class cpol0_cpha0_lsb0 extends apb_seqs;

     `uvm_object_utils(cpol0_cpha0_lsb0)

bit [7:0] ctrl;

extern function new(string name="cpol0_cpha0_lsb0");
extern task body();

endclass

function cpol0_cpha0_lsb0::new(string name="cpol0_cpha0_lsb0");
           super.new(name);
endfunction

task cpol0_cpha0_lsb0::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b00110010;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b00010101;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00100001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b10000011;});
       finish_item(req);
   end
endtask
//-----06--------------------------------cpol0_cpha1_lasb0---------------------------------
class cpol0_cpha1_lsb0 extends apb_seqs;

     `uvm_object_utils(cpol0_cpha1_lsb0)

bit [7:0] ctrl;

extern function new(string name="cpol0_cpha1_lsb0");
extern task body();

endclass

function cpol0_cpha1_lsb0::new(string name="cpol0_cpha1_lsb0");
           super.new(name);
endfunction

task cpol0_cpha1_lsb0::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b10110110;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b00110100;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b01010001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b10101010;});
       finish_item(req);
   end
endtask
//----07--------------------cpol1_cpha0_lasb0----------------------------------------
class cpol1_cpha0_lsb0 extends apb_seqs;

     `uvm_object_utils(cpol1_cpha0_lsb0)

bit [7:0] ctrl;

extern function new(string name="cpol1_cpha0_lsb0");
extern task body();

endclass

function cpol1_cpha0_lsb0::new(string name="cpol1_cpha0_lsb0");
           super.new(name);
endfunction

task cpol1_cpha0_lsb0::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b01111000;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b00011000;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00010001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b01110010;});
       finish_item(req);
   end
endtask
//-----08------------------------------cpol1_cpha1_lasb0---------------------------------------
class cpol1_cpha1_lsb0 extends apb_seqs;

     `uvm_object_utils(cpol1_cpha1_lsb0)

bit [7:0] ctrl;

extern function new(string name="cpol1_cpha1_lsb0");
extern task body();

endclass

function cpol1_cpha1_lsb0::new(string name="cpol1_cpha1_lsb0");
           super.new(name);
endfunction

task cpol1_cpha1_lsb0::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b10011110;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b01001000;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b01000001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b00011110;});
       finish_item(req);
   end
endtask
//-----09-----------------------------low_power_mode--------------------------------------------
class low_power_mode extends apb_seqs;

     `uvm_object_utils(low_power_mode)

bit [7:0] ctrl;

extern function new(string name="low_power_mode");
extern task body();

endclass

function low_power_mode::new(string name="low_power_mode");
           super.new(name);
endfunction

task low_power_mode::body();
   super.body();

if(!uvm_config_db #(bit[7:0])::get(null,"*","bit[7:0]",ctrl))
`uvm_fatal(get_type_name(), "cannot get ctrl , have you set it?")

repeat(1)
   begin
         req=apb_txn::type_id::create("req");

//-----------CR1------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b000; PWDATA==8'b00011101;});
       finish_item(req);

//-----------CR2------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b001; PWDATA==8'b00011011;});
       finish_item(req);

//-----------BR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b010; PWDATA==8'b00010001;});
       finish_item(req);

//-----------DR-------------
       start_item(req);
       assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b1; PADDR==3'b101; PWDATA==8'b00110110;});
       finish_item(req);
   end
endtask

//--------10-----------------------------apb_read-------------------------------------------
class apb_read extends apb_seqs;

    `uvm_object_utils(apb_read)

function new(string name="apb_read");
       super.new(name);
endfunction


task body();
       super.body();
         repeat(1)
            begin
              req=apb_txn::type_id::create("req");


              start_item(req);
              assert(req.randomize() with {PRESET_n==1'b1;PWRITE==1'b0;PADDR==3'b101;});
              finish_item(req);
            end
      endtask
endclass
