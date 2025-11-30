# GCD of Two Numbers (Verilog Implementation)

This project implements a hardware architecture for computing the Greatest Common Divisor (GCD) between two numbers using a clean datapath + controller design style.

The design currently uses 8-bit inputs, but can be scaled to any bit-width with only minimal changes to the datapath (primarily register sizes and comparator/subtractor widths).


## Project Overview

The GCD computation is carried out using a classical subtraction-based Euclidean algorithm:

The datapath contains the registers, subtractor, multiplexers, and comparator required to perform arithmetic and move data.

The controller (FSM) orchestrates the operation of the datapath by asserting control signals across well-defined states (load A, load B, compare, subtract, repeat…).

This modular split mirrors standard RTL design methodology and is suited for synthesis, simulation, and teaching digital design principles.

## Automation using tasks.jsonc

A VS Code build task (.vscode/tasks.jsonc) is included to streamline your workflow.
It automates:

Compiling the Verilog sources with iverilog

Generating a VCD file

Running the simulation with vvp

This eliminates the need to manually type iverilog commands each time.

To run it in VS Code:

Open the project folder.

Press Ctrl+Shift+B (or Cmd+Shift+B on macOS).

Select Run GCD Simulation.

The waveform output will be available as wave.vcd, which you can open in GTKWave.

