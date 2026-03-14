class seq_lib extends uvm_sequence#(mem_tx);
  `uvm_object_utils(seq_lib)
  mem_tx tx;
  mem_tx txq[$];
  `NEW_OBJ
endclass

class mem_wr_rd_seq extends seq_lib;
   `uvm_object_utils(mem_wr_rd_seq)
	`NEW_OBJ
  task body();
    //write transaction
    repeat(5)begin
    `uvm_do_with(req,{req.wr_rd==1;})
    //read transaction
    tx=new req;
      txq.push_back(tx);
    end
    repeat(5)begin
      tx=txq.pop_front();
      `uvm_do_with(req,{req.wr_rd==0;req.addr==tx.addr;})
    end
  endtask
endclass
