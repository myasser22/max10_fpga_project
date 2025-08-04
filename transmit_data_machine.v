 module transmit_data_machine #(parameter DATA_RATE_RANGE=2500 )
 ( 
  input  wire 											i_clk
 ,input  wire 											i_rst_n
 ,input  wire											i_en
 ,input  wire											i_stop_transmit
 ,input  wire	[$clog2(DATA_RATE_RANGE+1)-1:0]			i_data_rate
 ,input	 wire											i_fifo_empty
 ,output wire											o_fifo_re
 ,output reg											o_transmit_done

);

parameter  // synopsys enum states
IDLE =  1'b0, 
TRANSMIT = 1'b1;

reg  current_state , next_state ;
reg [$clog2(DATA_RATE_RANGE)-1:0] Data_rate_counter;
//reg trigger_data_len_counter;
reg trigger_data_rate_counter;
reg trigger_data_rate_counter_del ;


//sequential Logic
always @ (posedge i_clk or negedge i_rst_n)
if (!i_rst_n)
current_state <= IDLE;
else
current_state <= next_state;

//next_state logic and output logic - combined so as to share state decode logic
always @ (*)
begin
	 /*trigger_data_len_counter=1'b0;*/ o_transmit_done=1'b0; trigger_data_rate_counter =1'b0;
	case (current_state)
	IDLE:begin
		if (i_en) next_state=TRANSMIT;
		else next_state =IDLE;
		end
	TRANSMIT:begin
		//trigger_data_len_counter=1'b1;
		trigger_data_rate_counter =1'b1;
		if ( i_stop_transmit ) begin 
			next_state=IDLE;
			o_transmit_done=1'b1;
		end
		else	
		next_state=TRANSMIT;
		end
		
	default :  next_state =IDLE; 
	endcase
	
	
end



//data rate counter 
always @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n)
        Data_rate_counter <= 0;
    else if (trigger_data_rate_counter && (Data_rate_counter!=i_data_rate-1))
        Data_rate_counter <= Data_rate_counter + 1'b1;
	else 
		Data_rate_counter <= 0;
end

assign o_fifo_re =  (Data_rate_counter==1);

endmodule 