class mem_base_test extends uvm_test;
  `uvm_component_utils(mem_base_test)
  `NEW_COMP
  mem_env env;
  uvm_table_printer printer;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    //$display("build_phase happen");
    env=new("env",this);
  endfunction
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
   // $display("connect_phase happend");
  endfunction
  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
   // uvm_top.print_topology();
    printer=new();
    `uvm_info("TB_STRUCTURE",uvm_top.sprint(printer),UVM_MEDIUM)
  endfunction
endclass

class mem_wr_rd_test extends mem_base_test;
  `uvm_component_utils(mem_wr_rd_test)
 `NEW_COMP
  task run_phase(uvm_phase phase);
    mem_wr_rd_seq wr_rd_seq;
    wr_rd_seq=new("wr_rd_seq");
     phase.raise_objection(this);
    wr_rd_seq.start(env.agent.sqr);
    phase.phase_done.set_drain_time(this,100);
    phase.drop_objection(this);
  endtask
  
endclass







