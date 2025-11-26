vlog fp_pkg.sv fp_alignment.sv fp_alignment_tb.sv
vopt work.fp_alignment_tb -o fp_alignment_tb_opt +acc
vsim fp_alignment_tb_opt
add wave *
run -all
