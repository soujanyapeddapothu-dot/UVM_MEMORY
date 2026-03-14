module mem(clk,res,wr_rd,addr,wdata,rdata,valid,ready);
input clk,res,wr_rd,valid;
  input [`WIDTH-1:0]wdata;
  input [`ADDR_WIDTH-1:0]addr;
  output reg[`WIDTH-1:0]rdata;
output reg ready;
  reg [`WIDTH-1:0]mem[`DEPTH-1:0];
integer i;
always @(posedge clk)begin
    if(res==1)begin
  		    rdata=0;
			ready=0;
      for(i=0;i<`DEPTH;i=i+1)begin
 			mem[i]=0;
  	  end
  	end
  	else begin
  		if(valid==1)begin
  			ready=1;
  			if(wr_rd==1)begin
  				mem[addr]=wdata;
  			end
  			else rdata=mem[addr];
  		end
  
      	else ready=0;
     end
  end
endmodule


