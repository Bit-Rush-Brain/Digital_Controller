# Digital_Controller
SWYNEX Task 01: Specify Logic. Fictional practice case using synthetic data.

---

## Objective
Write the truth table and clock/reset assumptions, and validate them.

## Tools
Verilog, Cadence ncverilog, SimVision (Linux)

## Files
- `practice-data.csv`, `data-dictionary.csv`: synthetic input data
- `truth_table.csv`: 16-row truth table
- `digital_controller.v`: design
- `digital_controller_tb.v`: testbench
- `Evidence_waveform.png`: simulation waveform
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
ncverilog digital_controller.v tb digital_controller_tb.v +access+rwc +gui
```
Send the signals of `tb` to the waveform window and press Run.

## Workflow
1. Copied the practice data, keeping the values unchanged.
2. Derived the logic from the single row with output 1 (T08).
3. Wrote the design and testbench, then simulated.
4. Recorded results in `validation-template.csv`.
5. 

## Limitations
- Outputs are checked by inspection, not automatically
- Synthesis and timing analysis were not done
