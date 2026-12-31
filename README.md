# SWYNEX – Document Timing and Results

## Project Overview

This project was developed as part of my VLSI internship at SWYNEX Technologies. It focuses on documenting the functional simulation, timing assumptions, waveform behavior, and validation results of a combinational digital controller using Verilog.

## Design Description

The digital controller generates an output based on reset, enable, and two binary input signals.

### Logic Equation

```verilog
assign output_y = reset ? 1'b0 :
                  enable ? (input_a & input_b) : 1'b0;
```

### Signal Description

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Active-high reset |
| enable | Input | Active-high enable |
| input_a | Input | First binary input |
| input_b | Input | Second binary input |
| output_y | Output | Controller output |

## Timing Assumptions

- The design is purely combinational.
- No clock signal is required.
- Simulation timescale: 1 ns / 1 ps.
- Testbench settling interval: 10 ns.
- Total simulation duration: 180 ns.
- The settling interval is a testbench assumption and does not represent measured hardware propagation delay.

## Simulation Environment

| Component | Tool |
|---|---|
| Hardware Description Language | Verilog |
| Simulator | Icarus Verilog |
| Online Platform | EDA Playground |
| Waveform Viewer | EPWave |
| Waveform Format | VCD |

## Project Structure

```text
SWYNEX-Document-timing-and-results/
├── src/
│   └── digital_controller.v
├── testbench/
│   └── digital_controller_tb.v
├── data/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
├── results/
│   ├── simulation_results.csv
│   ├── validation_results.csv
│   └── simulation_log.txt
├── evidence/
│   ├── simulation_console.png
│   ├── waveform.png
│   └── validation_results.png
├── reports/
│   └── simulation_report.md
├── .gitignore
└── README.md
```

## Functional Simulation Results

| Metric | Result |
|---|---:|
| Total test cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Functional pass rate | 100% |
| Simulation duration | 180 ns |

All 16 binary input combinations were evaluated successfully. The output matched the expected result in every functional test case.

## Additional Validation

| Validation Case | Expected | Observed | Status |
|---|---|---|---|
| Normal input | 1 | 1 | PASS |
| Missing input | X | X | PASS |
| Constraint violation | Invalid input rejected | Invalid input rejected | PASS |

The constraint violation was tested using an integer input validation function before converting the value into a one-bit Verilog signal.

## Simulation Evidence

### 1. Functional Simulation Console

![Simulation Console](evidence/simulation_console.png)

### 2. Timing Waveform

![Timing Waveform](evidence/waveform.png)

### 3. Additional Validation Results

![Validation Results](evidence/validation_results.png)

## Reproducing the Simulation

### Method 1: EDA Playground

1. Open [EDA Playground](https://www.edaplayground.com/).
2. Select Icarus Verilog as the simulator.
3. Copy the source code from `src/digital_controller.v` into the design editor.
4. Copy the testbench from `testbench/digital_controller_tb.v` into the testbench editor.
5. Enable the waveform viewer.
6. Run the simulation.
7. Inspect the console output and EPWave waveform.

### Method 2: Local Icarus Verilog

Install Icarus Verilog and run the following commands from the project root directory:

```bash
iverilog -g2012 -o simulation.vvp src/digital_controller.v testbench/digital_controller_tb.v
vvp simulation.vvp
```

Open the generated `waveform.vcd` file using GTKWave to inspect the signal transitions.

## Input-to-Output Workflow

```text
Original Practice Dataset
          ↓
Digital Controller Design
          ↓
Verilog Testbench
          ↓
Icarus Verilog Simulation
          ↓
Console Output and VCD Waveform
          ↓
Validation Results
          ↓
Timing and Simulation Documentation
```

The original practice dataset is preserved in the `data` directory. Simulation observations and validation results are documented separately in the `results` directory.

## Detailed Documentation

For complete timing assumptions, validation observations, and limitations, refer to:

- [Simulation Report](reports/simulation_report.md)
- [Functional Results](results/simulation_results.csv)
- [Validation Results](results/validation_results.csv)
- [Simulation Log](results/simulation_log.txt)

## Limitations

- This project demonstrates functional simulation rather than physical timing signoff.
- No gate-level timing analysis was performed.
- Hardware propagation delays were not measured.
- Setup and hold time analysis was not applicable because the design is purely combinational.
- Input constraint validation was performed in the testbench rather than through a physical hardware interface.

## Key Learning Outcomes

- Combinational digital logic design.
- Verilog testbench development.
- Functional simulation and verification.
- Waveform interpretation using EPWave.
- Simulation timing assumptions.
- Input constraint validation.
- Engineering documentation and result reporting.

## Author

**Sairathnam J**

VLSI Internship Trainee – SWYNEX Technologies

GitHub: [saisingh7781](https://github.com/saisingh7781)

---

*This project is intended for educational and functional simulation purposes.*
