module synch_fifo 
#(  parameter DATA_WIDTH = 4,
    parameter DEPTH  = 40000,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
  input  wire 					i_clk
 ,input  wire 					i_rst_n
 ,input  wire 					i_write_en
 ,input  wire [DATA_WIDTH-1:0]	i_data_in
 ,input  wire					i_read_en
 ,output reg  [DATA_WIDTH-1:0]	o_data_out
 ,output wire 					o_empty
 ,output wire 					o_full

);

reg [ADDR_WIDTH:0] w_ptr, r_ptr; //// addition bit to detect full/empty condition
reg [DATA_WIDTH-1:0] fifo_mem [0:DEPTH-1]  /* synthesis ramstyle = "M9K" */;
wire wrap_around;
integer i;


//FIFO write operation
always @(posedge i_clk or negedge i_rst_n)begin
	if(!i_rst_n) begin
		//for(i=0;i<DEPTH-1 ; i=i+1) 
			//fifo_mem[i] <= {DATA_WIDTH{1'b0}};
		w_ptr<=0;
	end
	else if (i_write_en&&!o_full) begin
		fifo_mem[w_ptr] <= i_data_in;
		 w_ptr <= w_ptr + 1'b1;
	end //else if
		
end // always


//FIFO read operation
always @(posedge i_clk or negedge i_rst_n)begin
	if(!i_rst_n) begin
		o_data_out<={DATA_WIDTH{1'b0}};
		r_ptr <=0;
	end //if
	else if(i_read_en&&!o_empty) begin
		o_data_out<= fifo_mem[r_ptr];
		r_ptr<= r_ptr+1'b1;
		end //else if
	else if (o_empty) begin
	r_ptr<=0;
	//o_data_out<= fifo_mem[{DATA_WIDTH{1'b0}}];
	
	
	end 
	
	
	
	
end //always


//conditions
  assign wrap_around = w_ptr[ADDR_WIDTH] ^ r_ptr[ADDR_WIDTH]; // To check MSB of write and read pointers are different  
  //Full condition: MSB of write and read pointers are different and remainimg bits are same.
  assign o_full = wrap_around & (w_ptr[ADDR_WIDTH-1:0] == r_ptr[ADDR_WIDTH-1:0]); 
  //Empty condition: All bits of write and read pointers are same.
  assign o_empty = (w_ptr == r_ptr);

endmodule