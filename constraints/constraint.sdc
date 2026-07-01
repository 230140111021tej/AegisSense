#=============================
# AegisSense Timing Constraints
#=============================

create_clock -name clk -period 10 [get_ports clk]

set_input_delay 0.5 -clock clk [all_inputs]
set_output_delay 0.5 -clock clk [all_outputs]

set_clock_uncertainty 0.1 [get_clocks clk]

set_driving_cell -lib_cell INV_X1 [all_inputs]

set_load 0.05 [all_outputs]
