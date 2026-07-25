# Vending Machine Controller

A finite state machine (FSM) based vending machine controller implemented in synthesizable Verilog HDL. The design models the basic operation of a vending machine by allowing product selection, accepting coin inputs, dispensing the selected product once sufficient balance is available, and returning any remaining balance or a full refund when the transaction is cancelled.

---

## Features

- Moore FSM based controller
- Four selectable products
- Coin validation using a strobe signal
- Balance accumulation
- Product dispensing after sufficient payment
- Automatic change return
- Transaction cancellation with full refund
- Parameterized product pricing
- Synthesizable RTL implementation
- Dedicated simulation testbench

---

## Product Pricing

| Product | Selection Code | Price |
|---------|----------------|------:|
| Product A | `3'b001` | 5 |
| Product B | `3'b010` | 10 |
| Product C | `3'b011` | 15 |
| Product D | `3'b100` | 20 |

Maximum accepted balance: **20**

---

## FSM States

```
          +-------+
          | IDLE  |
          +-------+
             |
             | Enough Balance
             v
          +-------+
          | VEND  |
          +-------+
             |
             v
   +------------------+
   | RETURN_CHANGE    |
   +------------------+
             |
             v
          +-------+
          | IDLE  |
          +-------+
```

The controller also transitions directly from **IDLE** to **RETURN_CHANGE** when the cancel signal is asserted.

---

## Operation

1. Select a product.
2. Insert coins while asserting `coin_valid`.
3. The controller accumulates the balance.
4. Once the balance is greater than or equal to the selected product price:
   - The selected product is dispensed.
   - Any remaining balance is returned as change.
5. If `cancel` is asserted before vending, the entire balance is refunded.

---

## Testbench Coverage

The provided testbench verifies the following scenarios:

### Scenario 1
- Purchase Product A
- Exact payment
- Product dispensed successfully
- No change returned

### Scenario 2
- Purchase Product C
- Payment exceeds product price
- Product dispensed successfully
- Correct change returned

### Scenario 3
- Partial payment
- Transaction cancelled
- No product dispensed
- Full refund returned

---

## Files

```
Vending_Machine_Controller/
│
├── src/
│   └── vending_machine.v
│
├── tb/
│   └── vending_machine_tb.v
│
└── README.md
```

---

## Tools Used

- Verilog HDL
- Vivado
- ModelSim / QuestaSim
- Icarus Verilog
- EDA Playground

---

## Concepts Covered

- Finite State Machines (FSM)
- Moore Machine Design
- Sequential Logic
- State Transition Logic
- Balance Accumulation
- Conditional Decision Making
- Synchronous RTL Design
- Functional Simulation
- Testbench Development

---

## Future Improvements

Possible extensions include:

- Multiple coin denominations
- Product availability tracking
- Stock management
- Multiple product purchases
- Timeout for inactive transactions
- Seven-segment or LCD display interface
- Parameterized number of products
- Error handling for invalid selections

---

## Notes

- The design is fully synthesizable.
- Product prices are defined using local parameters for easy modification.
- Balance accumulation is limited to the configured maximum amount.
- A dedicated simulation testbench is included to validate normal purchase, excess payment, and cancellation scenarios.