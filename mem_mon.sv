class mem_mon extends uvm_monitor;
  `uvm_component_utils(mem_mon)
  `NEW_COMP
  uvm_analysis_port#(mem_tx) ap_port;
  virtual mem_intrf vif;
  mem_tx tx;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    //$display("monitor functionality will be happened");
    vif=top.pif;
	ap_port=new("ap_port",this);
endfunction
  task run_pahse(uvm_phase phase);
    forever begin
      @(vif.mon_cb);
      if(vif.mon_cb.valid==1 && vif.mon_cb.ready==1)begin
      tx=new();
      tx.wr_rd<=vif.mon_cb.wr_rd;
      tx.addr<=vif.mon_cb.addr;
        if(tx.wr_rd==1) begin
           tx.wdata<=vif.mon_cb.wdata;
        end
      else tx.wdata=0;
      if(tx.wr_rd==0)begin
        @(vif.mon_cb);
        tx.rdata<=vif.mon_cb.rdata;
      end
      else tx.rdata=0;
       ap_port.write(tx);     
      end
    end
  endtask

endclass
