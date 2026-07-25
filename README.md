# Digital Design using Verilog

A collection of synthesizable Verilog and SystemVerilog projects developed while learning digital design and RTL development. This repository progresses from fundamental combinational circuits to sequential systems, datapath design, finite state machines, clock domain crossing techniques, and serial communication protocols.

The objective of this repository is to build a strong foundation in digital hardware design through modular RTL implementation, simulation-driven verification, and progressively more complex digital systems.

---

# ✨ Key Focus Areas

- Modular RTL Design
- Combinational & Sequential Logic
- Register Transfer Level (RTL) Design
- Finite State Machines (FSM)
- Datapath Integration
- Hardware Accelerators
- Clock Domain Crossing (CDC)
- FIFO Design
- UART Communication
- Functional Verification using Verilog & SystemVerilog

---

# 📂 Repository Structure

```text
Digital_Design_Verilog/
│
├── 01_ALU_4bit/
├── 02_Registers/
├── 03_Datapath_Integration/
├── 04_Finite_State_Machines/
├── 05_Vending_Machine_Controller/
├── 06_GCD_Accelerator_Project/
├── 07_Traffic_Light_Controller/
├── 08_Clock_Domain_Crossing/
│   ├── Gray_Code/
│   ├── Synchronizers/
│   └── FIFOs/
├── 09_UART_Protocol/
└── README.md
```

---

# 📚 Projects

## 01. 4-bit ALU

A modular Arithmetic Logic Unit implementing common arithmetic and logical operations.

### Supported Operations

**Arithmetic**

- Addition
- Subtraction
- Multiplication
- Comparison

**Logical**

- AND
- OR
- XOR
- NOR

### Highlights

- Modular architecture
- Separate arithmetic and logic units
- Carry, Zero, Sign and Overflow flag generation
- Dedicated simulation testbench

---

## 02. Registers

Collection of commonly used register architectures used in sequential digital systems.

### Included Designs

- SISO Register
- SIPO Register
- PISO Register
- Universal Shift Register

### Universal Register Modes

- Shift Left
- Shift Right
- Parallel Load
- Hold

### Highlights

- Modular RTL implementation
- Separate simulation testbenches
- Clock-driven sequential logic
- Register Transfer Level design

---

## 03. Datapath Integration

A simple RTL datapath demonstrating interaction between registers and an ALU.

### Datapath

```
Register → ALU → Register
```

### Supported Operations

- Addition
- Subtraction
- Multiplication
- Comparison
- XOR
- NAND
- OR
- AND

### Highlights

- Register Transfer Level architecture
- ALU control signal handling
- Synchronous data movement
- Modular subsystem integration

---

## 04. Finite State Machines

Implementation of Moore and Mealy finite state machines.

### Included

- Moore FSM
- Mealy FSM

### Concepts Covered

- State Encoding
- Next-State Logic
- Output Logic
- Active-low Reset
- FSM Verification

---

## 05. Vending Machine Controller

A Moore FSM based vending machine controller capable of handling product selection, balance accumulation, dispensing, change return, and transaction cancellation.

### Features

- Moore FSM implementation
- Four selectable products
- Balance accumulation
- Coin validation
- Automatic change return
- Transaction cancellation
- Parameterized pricing
- Synthesizable RTL
- Functional simulation

### Concepts Covered

- FSM Design
- Sequential Controllers
- Conditional Decision Logic
- RTL Design
- Testbench Development

---

## 06. GCD Accelerator

Hardware implementation of the subtraction-based Euclidean Algorithm using separate controller and datapath modules.

### Architecture

- Register File
- Comparator
- Arithmetic Datapath
- FSM Controller
- Control Signal Routing

### Features

- 16-bit computation
- Start/Done handshake
- Controller-Datapath separation
- Iterative hardware implementation

---

## 07. Traffic Light Controller

A configurable traffic light controller coordinating multiple traffic phases using timed state transitions.

### Features

- Moore FSM implementation
- Parameterized Green, Yellow and Red timings
- One-second clock divider
- Active-low reset
- Modular timer design
- Functional simulation

---

## 08. Clock Domain Crossing (CDC)

A collection of fundamental Clock Domain Crossing building blocks used in modern digital systems.

### Gray Code

- Binary to Gray Converter
- Gray to Binary Converter

### Synchronizers

- Two Flip-Flop Synchronizer
- Pulse Synchronizer

### FIFOs

#### Synchronous FIFO

- Parameterized width and depth
- Circular buffer implementation
- Full and Empty flag generation
- Single clock operation

#### Asynchronous FIFO

Current implementation includes:

- Dual-clock architecture
- Gray-coded read/write pointers
- Pointer synchronizers
- Dual-port memory
- Independent read/write clock domains

**Current Status**

The asynchronous FIFO is under active development. Remaining work focuses on validating Full/Empty flag generation, debugging corner cases, and completing asynchronous verification.

---

## 09. UART Protocol

A modular UART (Universal Asynchronous Receiver Transmitter) implementation supporting full-duplex serial communication.

### Architecture

- Baud Rate Generator
- UART Transmitter
- UART Receiver
- Top-Level Integration

### Features

- Parameterized clock frequency and baud rate
- 16× oversampling baud generation
- 8-bit data transmission
- Full-duplex communication
- Modular RTL architecture
- SystemVerilog verification environment
- Dynamic TX-RX loopback testing

### Verification

The SystemVerilog testbench verifies:

- Transmitter functionality
- Receiver functionality
- Multiple data patterns
- Loopback communication
- Timeout detection
- Basic assertions for data correctness

---

# 🛠 Tools

- Verilog HDL
- SystemVerilog
- Vivado
- ModelSim / QuestaSim
- Icarus Verilog
- EDA Playground

---

# 🧠 Concepts Covered

## Combinational Logic

- Logic Gates
- Arithmetic Circuits
- Multiplexers
- Comparators
- ALU Design

## Sequential Logic

- Flip-Flops
- Registers
- Shift Registers
- Counters
- Timers
- Finite State Machines

## RTL & System Design

- Register Transfer Level (RTL)
- Datapath Integration
- Controller + Datapath Architecture
- Hardware Accelerators
- Modular RTL Design

## Clock Domain Crossing

- Gray Code
- Synchronizers
- FIFO Design
- Dual-Clock Architectures

## Communication Protocols

- UART Protocol
- Baud Rate Generation
- Serial Data Transmission
- Shift Register Based Communication

## Verification

- Functional Simulation
- SystemVerilog Testbench Development
- Assertions
- Loopback Verification
- Waveform Analysis
- RTL Debugging

---

# 🎯 Objectives

This repository is maintained to:

- Strengthen digital design fundamentals
- Practice modular RTL development
- Understand sequential hardware systems
- Learn scalable hardware architectures
- Improve simulation and debugging skills
- Build reusable RTL components
- Develop a structured RTL design portfolio

---

# 🚀 Roadmap

Planned additions include:

- SPI Controller
- I²C Controller
- Memory Modules
- Register File Enhancements
- APB Interface
- AXI-Lite Interface
- Instruction Decoder
- Hazard Detection Logic
- Cache Basics
- Simple Processor Datapath
- Pipelined RISC Processor
- Basic SoC Components

The long-term objective is to evolve from individual RTL building blocks into a complete processor-oriented digital system, where each project builds upon the concepts introduced in previous designs.

---

# 📌 Notes

- All RTL is written in synthesizable Verilog HDL.
- Verification is performed using Verilog and SystemVerilog testbenches.
- Projects emphasize readability, modularity, and incremental learning.
- Every completed project includes a dedicated simulation environment.
- Repository organization reflects a gradual progression from fundamental RTL blocks to communication protocols and system-level digital design.

---

# 🎓 Suitable For

- Digital Design Learning
- FPGA Practice
- RTL Development
- Interview Preparation
- Hardware Architecture Revision
- Verilog & SystemVerilog Portfolio