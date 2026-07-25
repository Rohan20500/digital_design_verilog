# UART (Universal Asynchronous Receiver Transmitter)

## Overview
This project implements a basic UART (Universal Asynchronous Receiver Transmitter) in Verilog. The design includes separate transmitter and receiver modules connected through a top-level module, along with a baud rate generator and a SystemVerilog testbench for functional verification.

The UART supports full-duplex communication with 8-bit data frames, one start bit, and one stop bit.

---

## Project Structure

```
UART/
├── baud_rate_gen.v
├── uart_tx.v
├── uart_rx.v
├── uart_top.v
├── uart_tb.sv
└── uart_if.sv
```

---

## Features

- Parameterized clock frequency and baud rate
- 16x oversampling baud tick generation
- UART Transmitter
- UART Receiver
- Full-duplex architecture
- Modular design
- SystemVerilog testbench with reusable tasks

---

## UART Frame Format

```
| Start | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | Stop |
|   0   | LSB -------------------------------> MSB |  1  |
```

- 1 Start Bit
- 8 Data Bits
- No Parity
- 1 Stop Bit

---

## Verification

The testbench verifies:

- Transmitter operation
- Receiver operation
- Multiple data patterns
- Dynamic TX-to-RX loopback
- Timeout detection
- Basic assertions for data correctness

---

## Simulation

The project was simulated using a SystemVerilog testbench. Different byte patterns were transmitted and received to verify correct UART functionality.

Example test patterns:

- 0xA5
- 0x41 ('A')
- 0x5A
- 0xFF
- Loopback test using 0x2D

---

## Future Improvements

Possible enhancements include:

- Configurable parity bit
- Multiple stop bits
- Variable data width
- TX/RX FIFO
- Error detection (Parity, Framing, Overrun)
- APB/AXI interface for SoC integration

---

## Learning Outcome

This project helped reinforce concepts such as:

- Finite State Machines (FSM)
- Shift Registers
- Baud Rate Generation
- Serial Communication
- SystemVerilog Testbench Development
- Functional Verification