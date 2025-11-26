vlog fp_pkg.sv fp_sorter.sv fp_sorter_tb.sv
vopt work.fp_sorter_tb -o fp_sorter_tb_opt +acc
vsim fp_sorter_tb_opt
add wave *
run -all
