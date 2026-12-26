# Task 2: Write Verilog

A small synthesizable controller. `out` goes to 1 on a rising clock edge only when reset is 0 and enable, input_a and input_b are all 1.
It continues from [Task 1](https://github.com/janmeshingale2212-tech/SWYNEX-Specify-logic).

## Workflow (original to output)
`data/practice-data.csv` (input) -> `rtl/controller.v` (design) -> `tb/tb_controller.v` (test) -> `results/` (logs, netlist)

## Changes from Task 1
- The design logic is unchanged. Added `timescale` and `default_nettype none`.
- The testbench now rejects missing or non-binary rows itself, so no separate Python step is needed.
- Added a synchronous reset test, synthesis, and a netlist simulation.

## Files
- `rtl/controller.v`: Verilog source
- `tb/tb_controller.v`: self-checking testbench
- `data/`: supplied practice data and dictionary, plus two SYNTHETIC bad inputs
- `results/`: simulation logs, synthesis log, netlist, validation.csv

## Tools
- EDA Playground with Icarus Verilog 12.0 for simulation
- Yosys 0.33 for synthesis (run separately, not on EDA Playground)

## How to run on EDA Playground
1. Open edaplayground.com and log in.
2. Paste `rtl/controller.v` into design.sv.
3. Paste `tb/tb_controller.v` into testbench.sv.
4. Add these files with the same names and paste in their contents from `data/`: `practice-data.csv`, `synthetic-missing.csv`, `synthetic-invalid.csv`.
5. Select Icarus Verilog 12.0 and click Run.
6. The log should show `Applied=16 Rejected=2 Errors=0`.

`run.sh` is optional. It repeats the simulation and synthesis on a computer with Icarus Verilog and Yosys.

## Results
16 rows applied, 2 synthetic rows rejected, 0 errors, for both the source and the synthesized netlist.
Yosys reported 0 problems and 3 cells: one flip-flop with synchronous reset and two logic gates.

## Assumptions
- One clock. Reset is synchronous, active high, with priority over enable.
- When enable is 0 the output becomes 0.
- Inputs are stable before the rising edge.
- The practice data does not define clock or reset behaviour, so these are design choices.

## Limitations
- Simulation and generic synthesis only: no FPGA or ASIC hardware, no timing analysis.
- Input rejection is done by the testbench. A 1-bit hardware input cannot detect a missing value.
