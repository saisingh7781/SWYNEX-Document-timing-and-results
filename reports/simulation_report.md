# SWYNEX – Task 04 Simulation Report

## 1. Project Overview

This project documents the functional simulation and timing behavior of a combinational digital controller using Verilog and Icarus Verilog on EDA Playground.

## 2. Design Description

The digital controller has the following signals:

- reset: Active-high reset
- enable: Active-high enable
- input_a: First binary input
- input_b: Second binary input
- output_y: Controller output

Logic equation:

output_y = reset ? 0 : enable ? (input_a & input_b) : 0

## 3. Timing Assumptions

- The design is purely combinational.
- No clock signal is used.
- Simulation timescale is 1 ns / 1 ps.
- Each test input is evaluated after a 10 ns settling interval.
- The total simulation duration is 180 ns.
- These intervals are testbench assumptions, not measured hardware propagation delays.

## 4. Simulation Environment

- HDL: Verilog
- Simulator: Icarus Verilog
- Platform: EDA Playground
- Waveform viewer: EPWave
- Waveform format: VCD

## 5. Simulation Results

| Metric | Result |
|---|---|
| Practice test cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Functional pass rate | 100% |
| Simulation duration | 180 ns |

All 16 combinations of the binary input signals were tested successfully.

## 6. Additional Validation

| Validation | Expected | Observed | Status |
|---|---|---|---|
| Normal input | 1 | 1 | PASS |
| Missing input | X | X | PASS |
| Constraint violation | Invalid input rejected | Invalid input rejected | PASS |

The constraint violation was checked using integer input validation before conversion to a one-bit signal.

## 7. Validation Evidence

- simulation_console.png: Functional simulation results.
- waveform.png: Signal transitions and timing behavior.
- validation_results.png: Additional validation cases.

## 8. Limitations

- This is a functional simulation, not physical timing signoff.
- No gate-level timing analysis was performed.
- Propagation delays, setup time and hold time were not measured.
- The input constraint check validates testbench values rather than a physical input port.

## 9. Conclusion

The digital controller successfully passed all 16 functional test cases and three additional validation checks. The recorded waveforms and simulation results demonstrate the expected combinational logic behavior.

