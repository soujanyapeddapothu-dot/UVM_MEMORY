interface mem_intrf(input reg clk,res);
  bit valid,ready;
  bit [`ADDR_WIDTH]addr;
  bit [`WIDTH-1:0]wdata,rdata;
  bit wr_rd;
  clocking drv_cb @(posedge clk);
    default input #0 output #1;
    input rdata,ready;
    output wr_rd,addr,wdata,valid;
  endclocking
  clocking mon_cb @(posedge clk);
    default input #0;
    input rdata,ready,wr_rd,addr,wdata,valid;
  endclocking

endinterface
