vlog fp_pkg.sv fp_sum_significands.sv fp_sum_significands_tb.sv
vopt work.fp_sum_significands_tb -o fp_sum_significands_tb_opt +acc
vsim fp_sum_significands_tb_opt
add wave *
run -all
