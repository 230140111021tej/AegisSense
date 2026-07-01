####################################################
# AegisSense ASIC Platform
####################################################

TOP = aegis_top

RTL = \
rtl/common/aegis_pkg.sv \
rtl/common/register_if.sv \
rtl/bus/apb_slave.sv \
rtl/top/aegis_top.sv

TB = \
tb/bus/apb_slave_tb.sv

all:
	@echo "Available targets:"
	@echo "  make lint"
	@echo "  make sim"
	@echo "  make synth"
	@echo "  make clean"

lint:
	verilator --lint-only --sv $(RTL)

sim:
	iverilog -g2012 -o sim/run.out $(RTL) $(TB)
	vvp sim/run.out

synth:
	yosys synthesis/synth.ys

clean:
	rm -rf obj_dir
	rm -f sim/run.out
	rm -f *.vcd
