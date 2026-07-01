# ==========================================================
# AegisSense OpenROAD Flow
# ==========================================================

read_lef ~/pdks/NangateOpenCellLibrary/Back_End/lef/NangateOpenCellLibrary.tech.lef
read_lef ~/pdks/NangateOpenCellLibrary/Back_End/lef/NangateOpenCellLibrary.lef

read_liberty ~/pdks/NangateOpenCellLibrary/Front_End/Liberty/NLDM/NangateOpenCellLibrary_typical.lib

read_verilog synthesis/aegis_netlist.v

link_design aegis_top

puts ""
puts "===== Design Loaded ====="

initialize_floorplan \
    -utilization 60 \
    -aspect_ratio 1.0 \
    -core_space 10 \
    -site FreePDK45_38x28_10R_NP_162NW_34O

puts ""
puts "===== Floorplan Created ====="

report_design_area

write_def openroad/results/floorplan.def
