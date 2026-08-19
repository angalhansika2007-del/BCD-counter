# BCD Counter using Verilog

## Description

This project implements a BCD (Binary Coded Decimal) counter using Verilog HDL.

The counter counts from 0 to 9 and automatically returns to 0 after reaching 9.

## Features

- 4-bit BCD counter
- Counts from 0 to 9
- Automatically resets to 0 after 9
- Asynchronous reset
- Includes a Verilog testbench
- Suitable for FPGA and digital logic simulation

## Files

- `bcd_counter.v` - Main BCD counter design
- `bcd_counter_tb.v` - Testbench for simulation
- `.gitignore` - Git ignored files

## Counting Sequence

| Decimal | BCD |
|--------:|:---:|
| 0 | 0000 |
| 1 | 0001 |
| 2 | 0010 |
| 3 | 0011 |
| 4 | 0100 |
| 5 | 0101 |
| 6 | 0110 |
| 7 | 0111 |
| 8 | 1000 |
| 9 | 1001 |
| 0 | 0000 |

## Simulation

The design can be simulated using tools such as:

- ModelSim
- QuestaSim
- Vivado
- Icarus Verilog
- EDA Playground

## Working

The counter increments on every positive edge of the clock.

When the counter reaches BCD value `1001` (decimal 9), the next clock pulse changes the count back to `0000`.

The reset input can also be used to immediately reset the counter to 0.

## Applications

BCD counters are commonly used in:

- Digital clocks
- Digital counters
- Frequency counters
- Digital displays
- Embedded systems
- FPGA-based digital systems

