`include "uvm_pkg.sv"
import uvm_pkg::*;
`include "common.sv"
`include "mem_tx.sv"
`include "memory.v"
`include "interface.sv"
`include "mem_cov.sv"
`include "mem_mon.sv"
`include "mem_drv.sv"
`include "mem_sqr.sv"
`include "mem_agent.sv"
`include "mem_env.sv"
`include "seq_lib.sv"
`include "test_case.sv"
module top;
 reg res,clk;
  mem_intrf pif(clk,res);
  mem dut (.clk(pif.clk),.res(pif.res),.wr_rd(pif.wr_rd),.addr(pif.addr),.valid(pif.valid),.ready(pif.ready),.wdata(pif.wdata),.rdata(pif.rdata));
  initial clk=0;
  always #5 clk=~clk;
  initial begin
    uvm_config_db#(virtual mem_intrf)::set (null,"*","vif",pif);
    run_test("mem_wr_rd_test");
  end
  initial begin
    $dumpfile("1.vcd");
    $dumpvars;
  end
  initial begin
    #500;
    $finish;
  end
endmodule
