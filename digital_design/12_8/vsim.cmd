vlog -sv nonblc_vs_blc.v nonblc_vs_blc_tb.v
vsim -voptargs=+acc nonblc_vs_blc_tb
add wave -r *
run -all