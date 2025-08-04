module data_flow_controller 
#(parameter DATA_LENGHTH_COUNTER=36024,
  parameter DATA_RATE_RANGE=50000 
 )
(
input [1:0] address
,input chipselect
,input clk
,input read
,input reset_n
,input write
,input [31:0] writedata
,output reg [31:0] readdata
,output wire [3:0] data_out   
);


wire [$clog2(DATA_RATE_RANGE+1)-1:0] 		transmit_rate;
reg 										trigger_ld_fifo;
wire 										trigger_transmit_data;
wire 										ld_fifo_done;
wire 								        trnasmit_data_done;
wire										stop_transmit;
//fifo signals
wire fifo_empty, fifo_full,fifo_re ,fifo_we;
wire [3:0] fifo_data_in;
wire transmit_outside;

//RegFile signals
reg [31:0] creg, data_reg; 
wire [31:0] status_reg;
reg write_delayed;


//load fifo machine 

load_fifo_machine I01load_fifo_machine(
.i_clk(clk)
,.i_rst_n(reset_n)
,.i_en(trigger_ld_fifo)
,.i_data_in(data_reg)
,.i_fifo_full(fifo_full)
,.o_fifo_we(fifo_we)
,.o_fifo_data_in(fifo_data_in)
,.o_load_fifo_done(ld_fifo_done) 

);

//sync_fifo instance
synch_fifo #(.DATA_WIDTH(4),.DEPTH(DATA_LENGHTH_COUNTER)) fifo_train(
 .i_clk (clk)
 ,.i_rst_n (reset_n)
 ,.i_write_en (fifo_we)
 ,.i_data_in (fifo_data_in)
 ,.i_read_en (fifo_re)
 ,.o_data_out (data_out)
 ,.o_empty (fifo_empty)
 ,.o_full(fifo_full)
);

//transmit data machine
transmit_data_machine  # (.DATA_RATE_RANGE(DATA_RATE_RANGE)) I01transmit_data_machine(
.i_clk(clk)
,.i_rst_n(reset_n)
,.i_en(trigger_transmit_data)
,.i_stop_transmit(stop_transmit)
,.i_data_rate(transmit_rate)
,.i_fifo_empty(fifo_empty)
,.o_fifo_re(fifo_re)
,.o_transmit_done(trnasmit_data_done)

);


//Reg File
//Avalon write 	
always @ ( posedge clk or negedge reset_n ) begin
	if ( !reset_n) begin
		creg 		<= 32'b0;
		data_reg 	<= 32'b0;
	end //if
	else if ( chipselect && write)
	begin
		case ( address )
			0 			: creg 		 <= writedata;
			1 			: data_reg 	 <= writedata;
		endcase
	end //else
		else
		begin
			creg <= creg;
			data_reg <= data_reg;
		end
end

//Avalon read 
always @ ( posedge clk or negedge reset_n ) begin
	if ( !reset_n) begin
		readdata 	<= 32'b0;
	end //if
	else if ( chipselect && read )
		begin
			case ( address )
				0 : readdata <= creg;
				1 : readdata <= data_reg;
				2 : readdata <= status_reg;
			endcase
		end
		else
			readdata <= 32'b0;
end


//Glue logic
always @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
        write_delayed <= 1'b0;
		  trigger_ld_fifo<=1'b0;
	end
    else if (address==1) begin
        write_delayed <= write;
		  trigger_ld_fifo<= write&!write_delayed;
	 end
end

/*always @(posedge clk or negedge reset_n) begin
    if (!reset_n)
        trigger_transmit_data <= 1'b0;
    else if (address==0)
		  trigger_transmit_data<= write&!write_delayed;
end
*/



//indication for fifo loading process
assign writing_in_fifo = trigger_ld_fifo && !ld_fifo_done;
//indication for transmiting via PIO
assign transmit_outside = trigger_transmit_data && !trnasmit_data_done;
assign transmit_rate = creg[15:0];
assign stop_transmit =creg[17];
assign trigger_transmit_data=creg[16]; 
assign status_reg={trnasmit_data_done,transmit_outside,fifo_empty,fifo_full,28'h0};






endmodule