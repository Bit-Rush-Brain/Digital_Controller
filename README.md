# Digital_Controller
SWYNEX Task 01: Specify Logic. Fictional practice case using synthetic data.

---

## Objective
Write the truth table and clock/reset assumptions, and validate them.

## Tools
Verilog, Cadence ncverilog, SimVision (Linux)

## Files
- `input/`: practice data and data dictionary (synthetic)
- `output/truth_table.csv`: 16-row truth table
- `rtl/`: design
- `tb/`: testbench
- `evidence/`: waveform and simulation log
- `validation-template.csv`: test results

---

## Logic
`out = ~reset & enable & input_a & input_b`

## Assumptions
- Single clock, 10 ns period, rising edge
- Synchronous, active-high reset with priority over enable
- enable = 0 gives out = 0
- Valid inputs are 0 or 1; missing values are not replaced
- Output updates on the rising edge following an input change

---

## How to Run
```
ncverilog rtl/digital_controller.v tb/digital_controller_tb.v +access+rwc +gui
```
Send the signals of `tb` to the waveform window and press Run.

## Workflow
1. Copied the practice data, keeping the values unchanged.
2. Derived the logic from the single row with output 1 (T08).
3. Wrote the design and testbench, then simulated.
4. Recorded results in `validation-template.csv`.

## Changes Made
`expected_output` is named `out` in the design and truth table.

## Limitations
- The invalid-value check (input_a = 2) is manual; the RTL cannot detect it
- Outputs are checked by inspection, not automatically
- Synthesis and timing analysis were not done
