# Project 15: Demonstrate the Datapath and Instruction Cycle Visualization using MARS 4.5

## Aim
To study and demonstrate the working of the datapath and instruction cycle in a MIPS processor using the MARS 4.5 simulator, and observe data movement through CPU components such as the ALU, registers, and memory.

## Tool
- MARS 4.5 (MIPS Assembler and Runtime Simulator)

## Project overview
This MIPS assembly program loads two integers from the data segment and performs addition, subtraction, multiplication, and integer division. It stores each result in memory and prints the result to the MARS Run I/O console.

The program provides instructions that can be stepped through in MARS to observe the processor datapath and the instruction execution stages: Fetch, Decode, Execute, Memory Access, and Write Back.

## Input values
- `num1 = 12`
- `num2 = 4`

## Expected output
```text
Addition (num1 + num2) = 16
Subtraction (num1 - num2) = 8
Multiplication (num1 * num2) = 48
Division (num1 / num2) = 3
```

## How to run in MARS 4.5
1. Open MARS 4.5.
2. Open `datapath_instruction_cycle.asm`.
3. Assemble the program.
4. Open the Execute view and enable the datapath / instruction execution visualization if available in your MARS build.
5. Run the program, or use single-step execution to inspect register and memory changes.
6. Check the Run I/O console for the arithmetic results and the Data Segment for the stored values.

## Datapath observations
- `lw` reads the two input words from memory into registers `$t0` and `$t1`.
- `add`, `sub`, and `mul` perform arithmetic operations and place results in temporary registers.
- `sw` writes calculated values back to the data segment.
- `div` performs integer division; `mflo` reads the quotient from the LO register.
- The print and exit operations use MARS system calls.

## Files
- `datapath_instruction_cycle.asm` — MIPS assembly source program.

## Result
The MIPS datapath and instruction execution were demonstrated using MARS 4.5. Single-step execution can be used to follow instruction flow and observe data movement among the Program Counter, instruction memory, registers, ALU, and data memory.

## Source
Prepared from the Computer Systems and Architecture Assignment-II (23ECE301), B.Tech V Semester, AY 2025–2026.
