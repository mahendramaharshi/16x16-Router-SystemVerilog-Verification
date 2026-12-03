onerror {quit -code 1}
vlib work
vlog -sv -timescale 1ns/1ps -f sim/files.f
vsim -coverage router_tb_top +TC=0
run -all
coverage save results/router.ucdb
quit -f
