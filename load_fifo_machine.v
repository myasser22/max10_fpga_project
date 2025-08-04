module load_fifo_machine (

  input  wire 					i_clk
 ,input  wire 					i_rst_n
 ,input  wire					i_en
// ,input 	wire 					i_done_ack
 ,input  wire	[31:0]			i_data_in
 ,input	 wire					i_fifo_full
 ,output reg					o_fifo_we
 ,output reg     [3:0]			o_fifo_data_in
 ,output reg					o_load_fifo_done 

);

parameter [1:0] // synopsys enum states
IDLE =  2'b00, 
SHIFT = 2'b01,
LOAD_DONE =2'b10;

reg [1:0] current_state , next_state ;
reg [2:0] counter;
reg trigger_counter;


//sequential Logic
always @ (posedge i_clk or negedge i_rst_n)
if (!i_rst_n)
current_state <= IDLE;
else
current_state <= next_state;

//next_state logic and output logic - combined so as to share state decode logic
always @ (*)
begin
	 trigger_counter=1'b0; o_load_fifo_done=1'b0; o_fifo_we=1'b0;
	case (current_state)
	IDLE:begin
		 trigger_counter=1'b0; o_load_fifo_done=1'b0;
		if (i_en) next_state=SHIFT;
		else next_state =IDLE;
		end
	
	SHIFT:begin
		trigger_counter=1'b1;
		o_fifo_we=1'b1;
		if      ((counter==3'b111) || i_fifo_full ) begin 
			next_state=LOAD_DONE;
		end
		else	
		next_state=SHIFT;
		end
		
	LOAD_DONE:begin
		o_load_fifo_done=1'b1;
		/*if (i_done_ack)*/ next_state=IDLE;
		/*else	
		next_state=LOAD_DONE;*/
		end	
		
	default :  next_state =IDLE; 
	endcase
	
	
end

always @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
        counter <= 3'b000;
		//o_fifo_data_in<= 4'b0000;
		//o_fifo_we<=1'b0;
	end
    else if (trigger_counter) begin
        counter <= counter + 1'b1;
		//o_fifo_data_in <= i_data_in>>4;
		//o_fifo_data_in <= i_data_in[(32-4*counter-1):(32-4-4*counter)];
		//o_fifo_we<=1'b1;
	end
end

always @ (*)
begin
	case (counter)
	3'b000:begin
				o_fifo_data_in <= i_data_in [31:28] ;
		end
	3'b001:begin
				o_fifo_data_in <= i_data_in [27:24] ;
		end
	3'b010:begin
				o_fifo_data_in <= i_data_in [23:20] ;
		end
	3'b011:begin
				o_fifo_data_in <= i_data_in [19:16] ;
		end
	3'b100:begin
				o_fifo_data_in <= i_data_in [15:12] ;
		end
		
	3'b101:begin
				o_fifo_data_in <= i_data_in [11:8] ;
		end

	3'b110:begin
				o_fifo_data_in <= i_data_in [7:4] ;
		end

	3'b111:begin
				o_fifo_data_in <= i_data_in [3:0] ;
		end
		
	default :  o_fifo_data_in =4'b0; 
	endcase
		
end



endmodule 