transcript on
if ![file isdirectory verilog_libs] {
	file mkdir verilog_libs
}

vlib verilog_libs/altera_ver
vmap altera_ver ./verilog_libs/altera_ver
vlog -vlog01compat -work altera_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/altera_primitives.v}

vlib verilog_libs/lpm_ver
vmap lpm_ver ./verilog_libs/lpm_ver
vlog -vlog01compat -work lpm_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/220model.v}

vlib verilog_libs/sgate_ver
vmap sgate_ver ./verilog_libs/sgate_ver
vlog -vlog01compat -work sgate_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/sgate.v}

vlib verilog_libs/altera_mf_ver
vmap altera_mf_ver ./verilog_libs/altera_mf_ver
vlog -vlog01compat -work altera_mf_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/altera_mf.v}

vlib verilog_libs/altera_lnsim_ver
vmap altera_lnsim_ver ./verilog_libs/altera_lnsim_ver
vlog -sv -work altera_lnsim_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/altera_lnsim.sv}

vlib verilog_libs/fiftyfivenm_ver
vmap fiftyfivenm_ver ./verilog_libs/fiftyfivenm_ver
vlog -vlog01compat -work fiftyfivenm_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/fiftyfivenm_atoms.v}
vlog -vlog01compat -work fiftyfivenm_ver {e:/intelfpga/18.1/quartus/eda/sim_lib/mentor/fiftyfivenm_atoms_ncrypt.v}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlib nios2_pre
vmap nios2_pre nios2_pre
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/nios2_pre.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_reset_controller.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_reset_synchronizer.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_avalon_st_adapter.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_avalon_sc_fifo.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_SRAM.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_NIOS_LEDs.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_NIOS_LEDs_cpu.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_NIOS_LEDs_cpu_debug_slave_sysclk.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_NIOS_LEDs_cpu_debug_slave_tck.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_NIOS_LEDs_cpu_debug_slave_wrapper.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_NIOS_LEDs_cpu_test_bench.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/data_flow_controller.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/load_fifo_machine.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/synch_fifo.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/transmit_data_machine.v}
vlog -vlog01compat -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_DEBUG.v}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_irq_mapper.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_avalon_st_adapter_error_adapter_0.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_rsp_mux_001.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_merlin_arbitrator.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_rsp_mux.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_rsp_demux.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_cmd_mux_002.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_cmd_mux.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_cmd_demux_001.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_cmd_demux.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_router_004.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_router_002.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_router_001.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/nios2_pre_mm_interconnect_0_router.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_merlin_slave_agent.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_merlin_burst_uncompressor.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_merlin_master_agent.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_merlin_slave_translator.sv}
vlog -sv -work nios2_pre +incdir+C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules {C:/Users/mahmo/Desktop/FPGA_Task/nios2_pre/nios2_pre/synthesis/submodules/altera_merlin_master_translator.sv}

