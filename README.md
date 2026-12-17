# Neander Processor

## Architecture

The Neander processor is composed of the following modules:

- PC: Program Counter, responsible for the program address.
- Control Unit: Controls the processor operation and generates control signals.
- Memory: Stores instructions and data.
- ALU: Performs arithmetic and logical operations.
- Time Register: Stores intermediate values during execution.
- Top Level: Integrates all modules and connects the processor components.

## Module Interconnections

The Top Level module connects all processor components.

The Control Unit coordinates the operation of the PC,
Memory, ALU and registers according to the instruction
being executed.
