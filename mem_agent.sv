class mem_agent extends uvm_agent;
  `uvm_component_utils(mem_agent)
   `NEW_COMP
  mem_sqr sqr;
  mem_drv drv;
  mem_mon mon;
  mem_cov cov;
  function void build_phase(uvm_phase phase);
    sqr=new("sqr",this);
    drv=new("drv",this);
    mon=new("mon",this);
    cov=new("cov",this);
  endfunction
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase); 
    drv.seq_item_port.connect(sqr.seq_item_export);
    mon.ap_port.connect(cov.analysis_export);

  endfunction
endclass
