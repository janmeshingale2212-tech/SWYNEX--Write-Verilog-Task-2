#!/bin/sh
# Needs Icarus Verilog and Yosys. Run: sh run.sh
set -e
cd "$(dirname "$0")"
ROOT=$PWD
cd data
iverilog -g2012 -Wall -o "$ROOT/results/sim.out" "$ROOT/rtl/controller.v" "$ROOT/tb/tb_controller.v"
vvp "$ROOT/results/sim.out" | tee "$ROOT/results/simulation-log.txt"
cd "$ROOT"
yosys -p "read_verilog rtl/controller.v; synth -top controller; check -assert; stat; write_verilog -noattr results/netlist.v" > results/synthesis-log.txt
cd data
iverilog -g2012 -o "$ROOT/results/gate.out" "$ROOT/results/netlist.v" "$ROOT/tb/tb_controller.v"
vvp "$ROOT/results/gate.out" | tee "$ROOT/results/gate-simulation-log.txt"
sed -i "s|$ROOT/||" "$ROOT/results/simulation-log.txt" "$ROOT/results/gate-simulation-log.txt"
rm -f waves.vcd "$ROOT/results/sim.out" "$ROOT/results/gate.out"
