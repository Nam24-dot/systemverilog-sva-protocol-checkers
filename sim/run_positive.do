if {[file exists work]} {
  vdel -all
}
vlib work
vlog -sv ../rtl/apb4_protocol_checker.sv ../tb/apb4_checker_tb.sv
vsim apb4_checker_tb
run -all
quit -f
