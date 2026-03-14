class mem_env extends uvm_env;
  `uvm_component_utils(mem_env)
   `NEW_COMP
  mem_agent agent;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent=new("agent",this);
  endfunction
endclass
