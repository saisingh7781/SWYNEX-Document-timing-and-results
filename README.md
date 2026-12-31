<div align="center">

# Digital Controller
### Timing Documentation & Functional Verification

**SWYNEX Technologies | VLSI Internship | Task 04**

![Verilog](https://img.shields.io/badge/HDL-Verilog-6C3BA5?style=for-the-badge)
![Icarus Verilog](https://img.shields.io/badge/Simulator-Icarus_Verilog-465775?style=for-the-badge)
![EPWave](https://img.shields.io/badge/Waveform-EPWave-8A2BE2?style=for-the-badge)
![Status](https://img.shields.io/badge/Simulation-Passed-2E8B57?style=for-the-badge)

Design • Simulation • Waveform Analysis • Validation • Documentation

</div>

---

## 01 | Project Overview

This project documents the functional verification and timing behavior of a combinational digital controller using Verilog. It covers the complete workflow from digital logic implementation and testbench development to simulation, waveform analysis, input validation, and engineering documentation.

The project was completed as part of the **SWYNEX Technologies VLSI Internship – Task 04**.

## 02 | Simulation Highlights

<div align="center">

| Metric | Result |
|:---:|:---:|
| Functional Test Cases | **16** |
| Passed | **16** |
| Failed | **0** |
| Functional Pass Rate | **100%** |
| Additional Validation Checks | **3 Passed** |
| Simulation Duration | **180 ns** |
| Simulation Resolution | **1 ps** |

</div>

> All functional test cases matched their expected outputs. Normal input, missing input, and constraint violation checks also passed.

## 03 | Digital Controller Architecture

### Design Specifications

| Parameter | Specification |
|---|---|
| Design Type | Combinational Logic |
| Reset | Active High |
| Enable | Active High |
| Input Width | 1 bit per signal |
| Output Width | 1 bit |
| Clock | Not Required |
| Settling Interval | 10 ns |

### Signal Description

| Signal | Direction | Width | Function |
|---|---|---:|---|
| `reset` | Input | 1 bit | Forces output to logic 0 |
| `enable` | Input | 1 bit | Enables logical operation |
| `input_a` | Input | 1 bit | First logical input |
| `input_b` | Input | 1 bit | Second logical input |
| `output_y` | Output | 1 bit | Controller output |

### Boolean Expression

\[
Y = \overline{Reset} \cdot Enable \cdot A \cdot B
\]

### Verilog Implementation

```verilog
assign output_y = reset ? 1'b0 :
                  enable ? (input_a & input_b) : 1'b0;
```

The controller produces a logic HIGH only when reset is inactive, enable is active, and both data inputs are HIGH.

## 04 | Technology Stack

<div align="center">

| Technology | Purpose |
|:---:|---|
| Verilog HDL | Digital logic design |
| Icarus Verilog | Compilation and simulation |
| EDA Playground | Online simulation environment |
| EPWave | Waveform visualization |
| GTKWave | Local waveform analysis |
| CSV | Structured result documentation |
| Markdown | Engineering documentation |

</div>

## 05 | Timing Assumptions

| Timing Parameter | Value |
|---|---|
| Simulation Time Unit | 1 ns |
| Simulation Precision | 1 ps |
| Test Input Evaluation Interval | 10 ns |
| Functional Test Completion | 160 ns |
| Final Validation Completion | 180 ns |

**Important:** The 10 ns settling interval is a testbench assumption used to evaluate stable outputs. It is not a measured propagation delay or a physical timing constraint.

## 06 | Verification and Validation

### Functional Verification

The controller was evaluated against all 16 combinations of its four binary inputs.

| Test ID | Reset | Enable | A | B | Expected | Observed | Status |
|---|---:|---:|---:|---:|---:|---:|:---:|
| T01 | 0 | 0 | 0 | 0 | 0 | 0 | PASS |
| T02 | 0 | 0 | 0 | 1 | 0 | 0 | PASS |
| T03 | 0 | 0 | 1 | 0 | 0 | 0 | PASS |
| T04 | 0 | 0 | 1 | 1 | 0 | 0 | PASS |
| T05 | 0 | 1 | 0 | 0 | 0 | 0 | PASS |
| T06 | 0 | 1 | 0 | 1 | 0 | 0 | PASS |
| T07 | 0 | 1 | 1 | 0 | 0 | 0 | PASS |
| T08 | 0 | 1 | 1 | 1 | 1 | 1 | PASS |
| T09 | 1 | 0 | 0 | 0 | 0 | 0 | PASS |
| T10 | 1 | 0 | 0 | 1 | 0 | 0 | PASS |
| T11 | 1 | 0 | 1 | 0 | 0 | 0 | PASS |
| T12 | 1 | 0 | 1 | 1 | 0 | 0 | PASS |
| T13 | 1 | 1 | 0 | 0 | 0 | 0 | PASS |
| T14 | 1 | 1 | 0 | 1 | 0 | 0 | PASS |
| T15 | 1 | 1 | 1 | 0 | 0 | 0 | PASS |
| T16 | 1 | 1 | 1 | 1 | 0 | 0 | PASS |

### Additional Validation

| Validation Case | Expected Behavior | Observed Behavior | Result |
|---|---|---|:---:|
| Normal Input | Logic 1 | Logic 1 | PASS |
| Missing Input | Unknown (X) | Unknown (X) | PASS |
| Constraint Violation | Invalid input rejected | Invalid input rejected | PASS |

The constraint violation test uses a synthetic integer value outside the permitted binary range and validates it before conversion to a one-bit signal.

## 07 | Simulation Evidence

### Functional Simulation Console

Confirms successful execution of all 16 functional test cases.

![Functional Simulation](evidence/simulation_console.png)

### Digital Controller Waveform

Illustrates signal transitions and output behavior throughout the simulation.

![Timing Waveform](evidence/waveform.png)

### Additional Validation Results

Demonstrates normal input behavior, missing input handling, and constraint violation validation.

![Validation Results](evidence/validation_results.png)

## 08 | Project Workflow

```text
Original Practice Dataset
          │
          ▼
Digital Controller Design
          │
          ▼
Verilog Testbench Development
          │
          ▼
Icarus Verilog Simulation
          │
          ▼
Console Output + VCD Waveform
          │
          ▼
Functional Verification
          │
          ▼
Input Validation
          │
          ▼
Engineering Documentation
```

The original practice dataset is preserved separately from simulation outputs and validation records.

## 09 | Repository Structure

```text
SWYNEX-Document-timing-and-results/
│
├── src/
│   └── digital_controller.v
│
├── testbench/
│   └── digital_controller_tb.v
│
├── data/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
│
├── results/
│   ├── simulation_results.csv
│   ├── validation_results.csv
│   └── simulation_log.txt
│
├── evidence/
│   ├── simulation_console.png
│   ├── waveform.png
│   └── validation_results.png
│
├── reports/
│   └── simulation_report.md
│
├── .gitignore
└── README.md
```

## 10 | Reproducing the Simulation

### Option A — EDA Playground

1. Open [EDA Playground](https://www.edaplayground.com/).
2. Select Icarus Verilog.
3. Paste the design source into the design editor.
4. Paste the testbench into the testbench editor.
5. Enable EPWave waveform viewing.
6. Run the simulation.

### Option B — Local Simulation

Run the following commands from the project root directory:

```bash
iverilog -g2012 -o simulation.vvp src/digital_controller.v testbench/digital_controller_tb.v
vvp simulation.vvp
gtkwave waveform.vcd
```

**Prerequisites:** Icarus Verilog and GTKWave installed locally.

## 11 | Engineering Documentation

| Document | Description |
|---|---|
| [Simulation Report](reports/simulation_report.md) | Timing assumptions and simulation analysis |
| [Functional Results](results/simulation_results.csv) | All 16 functional test observations |
| [Validation Results](results/validation_results.csv) | Additional validation records |
| [Simulation Log](results/simulation_log.txt) | Recorded simulator output |
| [Practice Dataset](data/practice-data.csv) | Original input dataset |

## 12 | Limitations

- Functional simulation only; no physical timing signoff.
- No gate-level simulation or static timing analysis.
- No measured hardware propagation delays.
- No setup or hold time analysis.
- Constraint validation is performed at the testbench level.
- Additional synthetic inputs are separate from the original practice dataset.

## 13 | Key Engineering Outcomes

- Designed and verified combinational digital logic.
- Developed a structured Verilog testbench.
- Validated complete binary input coverage.
- Interpreted digital timing waveforms.
- Documented timing assumptions and simulation limitations.
- Recorded reproducible functional verification results.

---

<div align="center">

### Developed by Sairathnam J

**VLSI Internship Trainee | SWYNEX Technologies**

[![GitHub](https://img.shields.io/badge/GitHub-saisingh7781-181717?style=for-the-badge&logo=github)](https://github.com/saisingh7781)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Sairathnam_J-0077B5?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/sairathnam-j-101202372/)

**Design. Verify. Document.**

*Educational and functional simulation project.*

</div>
