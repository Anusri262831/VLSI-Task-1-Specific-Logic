VLSI Task 1 – Specific Logic Design and Verification

Project Overview
This project implements and verifies a combinational logic circuit using Verilog HDL as part of a VLSI Design Internship task.

Objective
To design a logic circuit using the given inputs and verify its functionality through simulation.

Inputs and Output
- reset – Reset input
- enable – Enable input
- a – Input A
- b – Input B
- y – Output

Boolean Logic Equation

verilog
assign y = (~reset) & enable & a & b;

The output y becomes HIGH only when:
- reset = 0
- enable = 1
- a = 1
- b = 1

For all other valid binary input combinations, the output is LOW.

Design Files
- controller.v – Verilog design source code.
- testbench.v – Testbench for functional verification.
- TRUTH TABLE.xlsx – Truth table.
- Assumptions.xlsx – Design assumptions.
- Task_1_Specific_Logic_Report.pdf – Project report.
- specific_logic.xpr – Vivado project file.
- testbench_behav.wcfg – Simulation waveform configuration.
- validation.jpeg – Validation evidence.
- verification.jpeg – Verification evidence.

Simulation and Verification
The design was simulated using AMD Xilinx Vivado 2025.1.

Behavioral simulation was used to verify the output for all 16 possible binary input combinations.

Validation Notes
The testbench also explores X and Z simulation values. These are HDL simulation states and do not represent actual physical voltage inputs.

Tools Used
- Verilog HDL
- AMD Xilinx Vivado 2025.1
- WPS Spreadsheet
- GitHub

Conclusion
The combinational logic design was implemented in Verilog HDL and tested using a simulation testbench. The truth table and simulation evidence are included in this repository.
