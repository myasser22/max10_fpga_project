# stop any simulation that is currently running 
quit -sim

#create the defualt "work" library
vlib work;

#compile the verilog source code in the parent folder
vlog ../../*.v

#compile the verilog code of the testbench
vlog *.v

#start the simulator
#vsim work.tb_data_flow_controller -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L fiftyfivenm_ver -L rtl_work -L work -voptargs="+acc"
vsim -voptargs=+acc work.tb_data_flow_controller 
#show waveform 
do wave.do

run 350 ns

