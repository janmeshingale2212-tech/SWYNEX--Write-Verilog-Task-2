# Task 2: Write Verilog

This is my second VLSI internship task, a small controller written in Verilog. The output `out` becomes 1 at the rising clock edge only if `reset` is 0 and `enable`, `input_a` and `input_b` are all 1. It builds on my [Task 1](https://github.com/janmeshingale2212-tech/SWYNEX-Specify-logic).

## What's in the repo
- `rtl/controller.v` is the design
- `tb/tb_controller.v` is the testbench
- `data/` has the practice data, data dictionary and two bad inputs (synthetic)
- `results/` has the logs, netlist, validation table and [waveform](results/task%202%20Output%20Waveform.png)

## Tools
I used Notepad++ and EDA Playground (Icarus Verilog 12.0). I had AI help to debug the code, testbench and this README.
I ran the synthesis check myself with Yosys 0.72+19: 0 problems, 3 cells (two AND gates and one flip-flop).
Screenshots: [Yosys check](results/yosys%20check.png) and [EDA Playground log](results/SWYNEX%20Task%202%20Output%20.png). 
The saved logs and netlist in `results/` were generated with Yosys 0.33.

## What changed from Task 1
The logic is the same. The testbench now skips bad rows by itself, so the Python check isn't needed. It also tests the reset, and there is now a synthesis check.

## How to run it
1. Open EDA Playground.
2. Copy `controller.v` into design.sv and `tb_controller.v` into testbench.sv.
3. Next to testbench.sv, add `practice-data.csv`, `synthetic-missing.csv` and `synthetic-invalid.csv` from `data/`.
4. Select Icarus Verilog 12.0, tick "Open EPWave after run" and click Run.

## Results
All 16 practice rows passed and both bad rows were rejected (`Applied=16 Rejected=2 Errors=0`). The synthesized netlist gave the same result, using one flip-flop and two gates.

## Assumptions
- Reset is synchronous, active high, and has priority over enable.
- If `enable` is 0, the output is 0.
- Inputs don't change right at the clock edge.
- The practice data says nothing about clock or reset, so I chose these.

## Limitations
- Only simulated and synthesized, not tried on hardware. Timing isn't checked.
- Bad inputs are caught by the testbench, not by the circuit.
