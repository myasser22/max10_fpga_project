onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider CLK
add wave -noupdate /tb_data_flow_controller/clk_tb
add wave -noupdate -label "Reset" /tb_data_flow_controller/reset_n_tb
add wave -noupdate -label "Address" -radix hexadecimal /tb_data_flow_controller/address_tb
add wave -noupdate -label "Chip Select" /tb_data_flow_controller/chipselect_tb
add wave -noupdate -label "Write" /tb_data_flow_controller/write_tb
add wave -noupdate -label "Read" /tb_data_flow_controller/read_tb
add wave -noupdate -divider "Data"
add wave -noupdate -label "Write Data" -radix hexadecimal /tb_data_flow_controller/writedata_tb
add wave -noupdate -label "Read Data" -radix hexadecimal /tb_data_flow_controller/readdata_tb
add wave -noupdate -label "LEDs" /tb_data_flow_controller/data_out_tb
add wave -noupdate -divider DUT
add wave -noupdate /tb_data_flow_controller/DUT/DATA_LENGHTH_COUNTER
add wave -noupdate /tb_data_flow_controller/DUT/DATA_RATE_RANGE
add wave -noupdate /tb_data_flow_controller/DUT/IDLE
add wave -noupdate /tb_data_flow_controller/DUT/LOAD_FIFO
add wave -noupdate /tb_data_flow_controller/DUT/TRANSMIT_DATA
add wave -noupdate /tb_data_flow_controller/DUT/address
add wave -noupdate /tb_data_flow_controller/DUT/chipselect
add wave -noupdate /tb_data_flow_controller/DUT/clk
add wave -noupdate /tb_data_flow_controller/DUT/read
add wave -noupdate /tb_data_flow_controller/DUT/reset_n
add wave -noupdate /tb_data_flow_controller/DUT/write
add wave -noupdate /tb_data_flow_controller/DUT/writedata
add wave -noupdate /tb_data_flow_controller/DUT/readdata
add wave -noupdate /tb_data_flow_controller/DUT/data_out
add wave -noupdate /tb_data_flow_controller/DUT/data_len
add wave -noupdate /tb_data_flow_controller/DUT/transmit_rate
add wave -noupdate /tb_data_flow_controller/DUT/st_transmit
add wave -noupdate /tb_data_flow_controller/DUT/trigger_ld_fifo
add wave -noupdate /tb_data_flow_controller/DUT/trigger_transmit_data
add wave -noupdate /tb_data_flow_controller/DUT/stop_transmit
add wave -noupdate /tb_data_flow_controller/DUT/start_ld_fifo
add wave -noupdate /tb_data_flow_controller/DUT/ld_fifo_done
add wave -noupdate /tb_data_flow_controller/DUT/load_fifo_done_ack
add wave -noupdate /tb_data_flow_controller/DUT/trnasmit_data_done
add wave -noupdate /tb_data_flow_controller/DUT/fifo_empty
add wave -noupdate /tb_data_flow_controller/DUT/fifo_full
add wave -noupdate /tb_data_flow_controller/DUT/fifo_we
add wave -noupdate /tb_data_flow_controller/DUT/fifo_re
add wave -noupdate /tb_data_flow_controller/DUT/fifo_data_in
#add wave -noupdate /tb_data_flow_controller/DUT/writing_in_fifo
add wave -noupdate /tb_data_flow_controller/DUT/transmit_outside
add wave -noupdate /tb_data_flow_controller/DUT/creg
add wave -noupdate /tb_data_flow_controller/DUT/data_reg
add wave -noupdate /tb_data_flow_controller/DUT/status_reg
add wave -noupdate /tb_data_flow_controller/DUT/current_state
add wave -noupdate /tb_data_flow_controller/DUT/next_state
add wave -noupdate /tb_data_flow_controller/DUT/i_clk
add wave -noupdate /tb_data_flow_controller/DUT/i_rst_n

add wave -noupdate -divider FIFO
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/DATA_WIDTH
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/DEPTH
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/ADDR_WIDTH
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/i_clk
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/i_rst_n
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/i_write_en
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/i_data_in
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/i_read_en
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/o_data_out
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/o_empty
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/o_full
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/w_ptr
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/r_ptr
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/fifo_mem
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/wrap_around
add wave -noupdate /tb_data_flow_controller/DUT/fifo_train/i

add wave -noupdate -divider I01load_fifo_machine
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/IDLE
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/SHIFT
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_clk
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_rst_n
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_en
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_data_in
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_fifo_full
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/o_fifo_we
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/o_fifo_data_in
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/o_load_fifo_done
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/current_state
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/next_state
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/counter
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/trigger_counter
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/IDLE
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/SHIFT
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_clk
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_rst_n
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_en
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_data_in
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/i_fifo_full
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/o_fifo_we
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/o_fifo_data_in
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/o_load_fifo_done
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/current_state
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/next_state
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/counter
add wave -noupdate /tb_data_flow_controller/DUT/I01load_fifo_machine/trigger_counter
add wave -noupdate -divider I01transmit_data_machine
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/DATA_LENGHTH_COUNTER
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/DATA_RATE_RANGE
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/IDLE
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/TRANSMIT
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/i_clk
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/i_rst_n
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/i_en
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/i_Data_len
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/i_data_rate
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/i_fifo_empty
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/o_fifo_re
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/o_tranmit_done
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/current_state
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/next_state
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/Data_len_counter
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/Data_rate_counter
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/trigger_data_len_counter
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/trigger_data_rate_counter
add wave -noupdate /tb_data_flow_controller/DUT/I01transmit_data_machine/trigger_data_rate_counter_del
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {20000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 73
configure wave -valuecolwidth 61
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 10
configure wave -timeline 1
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {350 ns}
run 5000 ns












