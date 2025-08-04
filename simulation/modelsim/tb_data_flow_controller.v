 `timescale 1ns/1ns
module tb_data_flow_controller;

//variables declaration
       reg [1:0] 	address_tb;
       reg       	chipselect_tb;
       reg       	clk_tb;           
       reg       	read_tb;
       reg       	reset_n_tb;
	   reg			write_tb;
	   reg 	[31:0]	writedata_tb;
       wire [31:0]  readdata_tb; 
	   wire [3:0]   data_out_tb;


integer i;
parameter DATALENGTH=3;

reg [31:0] combined_trains_20 [DATALENGTH-1:0];


//assign write_data= {2'b00,start_transmit_data,data_len,data_rate,st_load_fifo};

initial 
begin

//signals initial values
    address_tb=2'b00;
    chipselect_tb=1'b0;
	clk_tb=1'b0;
    read_tb=1'b0;           
    reset_n_tb=1'b1;
	write_tb = 1'b0;
	writedata_tb=0;

//test cases
	#100 reset_n_tb=1'b0;
	#200 reset_n_tb=1'b1;

	
	
	
	
//initialize
	combined_trains_20[0]=32'habab_abab;
	combined_trains_20[1]=32'hcdcd_cdcd;
	combined_trains_20[2]=32'hefef_efef;
		
	for (i=0; i<= DATALENGTH-1; i=i+1 )begin
	
	// send data
	#40 writedata_tb <= combined_trains_20[i];
	#10 address_tb <=2'b01;
	#5 chipselect_tb <=1'b1;
	#7 write_tb<=1'b1;
	#20 writedata_tb<=32'h0000_0000;
		chipselect_tb<=1'b0;
		write_tb <=1'b0;
		
   #200;
	end

	
	
// send transmit and configure data rate	
	#20 writedata_tb<=32'b0_0000000000000_0_1_0000000000000110;
	#10 address_tb <=2'b00;
	#5 chipselect_tb <=1'b1;
	#7 write_tb<=1'b1;
	#200 writedata_tb<=32'h0000_0000;
	chipselect_tb<=1'b0;
	write_tb <=1'b0;
	
	#20000;
	
	// send stop_transmit
	#20 writedata_tb<=32'b0_0000000000000_1_0_0000000000000110;
	#10 address_tb <=2'b00;
	#5 chipselect_tb <=1'b1;
	#7 write_tb<=1'b1;
	#200 writedata_tb<=32'h0000_0000;
	chipselect_tb<=1'b0;
	write_tb <=1'b0;
	
end



//clock generation
parameter clock_period =20; //time unit is 1ns
always # (clock_period/2) clk_tb =~clk_tb;

//design instantiation
data_flow_controller DUT(
.address(address_tb)
,.chipselect(chipselect_tb)
,.read(read_tb)
,.clk(clk_tb)          
,.reset_n(reset_n_tb)
,.write(write_tb)
,.writedata(writedata_tb) 
,.readdata(readdata_tb)
,.data_out(data_out_tb)

);




 endmodule 