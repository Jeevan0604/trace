`include "uvm_macros.svh"
import uvm_pkg::*;

module top_tb; 
  // Interface
 
  jtag_if vif();

  // DUT
 
  debug_module dut (
    .tck    (vif.tck),
    .tms    (vif.tms),
    .tdi    (vif.tdi),
    .trst_n (vif.trst_n),
    .tdo    (vif.tdo),
    

    // Debug/System
  .dbg_clk    (vif.dbg_clk),
  .dbg_resetn (vif.dbg_resetn),
  .PCLK       (vif.PCLK),
  .PRESETn    (vif.PRESETn),

  .pb_insn_valid (vif.pb_insn_valid),
  .pb_insn       (vif.pb_insn)



  );

  
  // BFM
  
  jtag_bfm bfm;


initial begin
  vif.tck = 0;
  forever #5 vif.tck = ~vif.tck;   
end
  
  
  initial begin
    vif.trst_n = 0;
    #20;
    vif.trst_n = 1;
  end

  initial begin 
  $shm_open("wave.shm");
  $shm_probe("ACTMF");
  end
  
  initial begin

    
uvm_config_db#(virtual jtag_if)::set(uvm_root::get(), "*", "vif", vif);

  run_test("dmi_test");
   #10000;

   $finish;
  end

endmodule
