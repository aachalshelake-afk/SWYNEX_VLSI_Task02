# Simulated Digital Controller - Verilog Implementation

## 1. Overview & Workflow (Original-to-Output)
1. **Input Analysis**: Examined `practice-data.csv` (16 records) and `data-dictionary.csv` (6 fields).
2. **Logic Deduction**: Identified a combinational Gated-AND behavior where `expected_output` is `1` if and only if `reset = 0`, `enable = 1`, `input_a = 1`, and `input_b = 1`.
3. **HDL Implementation**: Wrote a synthesizable Verilog module (`digital_controller.v`) using standard `always @(*)` combinational logic.
4. **Verification**: Created `tb_digital_controller.v` to verify all 16 truth-table combinations along with missing-input (`x`) and constraint-violation edge cases.

## 2. Inputs & Data Dictionary
All inputs are 1-bit binary signals (`0` or `1`):
- `reset`: Active-high synchronous/combinational reset. Forces output to `0` when `1`.
- `enable`: Active-high control signal. Enables logical AND evaluation when `1`.
- `input_a`: 1-bit data operand A.
- `input_b`: 1-bit data operand B.
- `expected_output`: 1-bit computed result.

## 3. Assumptions & Constraints
- **Constraint 1 (Reset Priority)**: `reset` has higher priority than `enable`. Asserting `reset = 1` and `enable = 1` simultaneously is treated as a constraint state where `reset` safely forces the output to `0`.
- **Constraint 2 (Missing Values)**: Unknown/missing inputs (`x` or `z`) are not silently replaced with `0` or `1` in hardware; standard 4-state Verilog logic propagation applies.
- **Timing Assumption**: Modeled as pure combinational logic (no clock signal was specified in `data-dictionary.csv`).

## 4. Setup & Reproducibility
To reproduce the simulation results using **Icarus Verilog** (or EDA Playground):
```bash
iverilog -o sim_out digital_controller.v tb_digital_controller.v
vvp sim_out
```

## 5. Limitations
- Single-bit datapath only; multi-bit vector operations require parameterizing input widths.
- No clock or sequential registers are included since no `clk` field was defined in the input dataset.
- 
