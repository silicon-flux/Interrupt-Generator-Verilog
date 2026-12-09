Interrupt Generator using Verilog HDL

PROJECT OVERVIEW

This project implements an Interrupt Generator using Verilog HDL.

The design supports six different interrupt sources. Each interrupt has an individual enable signal, along with a global interrupt enable signal to control the overall interrupt generation.

The global interrupt is generated when at least one enabled interrupt source becomes active and the global interrupt enable is HIGH.

INTERRUPT SOURCES

1. Watchdog Interrupt
2. Brownout Interrupt
3. Power Failure Interrupt
4. Clock Failure Interrupt
5. Wakeup Interrupt
6. System Sleep Interrupt

FEATURES

- Supports six independent interrupt sources.
- Individual enable control for each interrupt.
- Global interrupt enable functionality.
- Individual interrupt output generation.
- Global interrupt output generation.
- Combinational logic-based interrupt gating.

WORKING PRINCIPLE

Each individual interrupt output depends on three conditions:

- Global interrupt enable must be HIGH.
- Corresponding interrupt input must be HIGH.
- Corresponding individual interrupt enable must be HIGH.

The global interrupt output becomes HIGH when any one of the individual interrupt outputs is HIGH.

RTL DESIGN

The RTL design uses:

- AND logic for individual interrupt gating.
- OR logic for combining individual interrupt outputs.
- Continuous assignments using Verilog assign statements.

VERIFICATION

A Verilog testbench is developed to verify the interrupt generator functionality.

The testbench includes the following test scenarios:

- All interrupt inputs and enables LOW.
- Brownout interrupt activation.
- Clock failure and system sleep interrupt activation.
- Global interrupt disabled/enabled conditions.
- Individual interrupt enable disabled conditions.

Randomized test scenarios are also included in the testbench code as commented-out code.

TOOLS USED

- Xilinx Vivado
- ModelSim
- EDA Playground

PROJECT FILES

- interrupt_generator.v – RTL design
- interrupt_generator_tb.v – Testbench

AUTHOR

Aspiring ASIC Design Verification Engineer | VLSI Enthusiast
