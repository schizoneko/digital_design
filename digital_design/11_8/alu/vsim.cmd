vlog -sv alu_tb.v
vsim -voptargs=+acc alu_top_tb
add wave -r *
run -all