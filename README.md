# APB-Based SPI Master Design and UVM Verification

![Verilog](https://img.shields.io/badge/RTL-Verilog-blue)
![SystemVerilog](https://img.shields.io/badge/Verification-SystemVerilog-orange)
![UVM](https://img.shields.io/badge/Methodology-UVM-green)
![Protocol](https://img.shields.io/badge/Protocol-APB%20%7C%20SPI-purple)
![Domain](https://img.shields.io/badge/Domain-VLSI-red)

## 📌 Project Overview

This project implements an **Advanced Peripheral Bus (APB) based Serial Peripheral Interface (SPI) Master** using Verilog HDL, along with a SystemVerilog-based Universal Verification Methodology (UVM) testbench.

The design enables communication between an APB master and an SPI slave through a register-based interface. It supports all four SPI operating modes, configurable bit ordering, baud-rate generation, status flags, and interrupt handling.

The verification environment validates the functionality of the design using UVM agents, sequences, monitors, a scoreboard, and functional coverage.

## 🎯 Project Objectives

- Design an APB-compatible SPI Master using Verilog HDL.
- Implement an APB slave interface using a Finite State Machine (FSM).
- Support all four SPI operating modes.
- Support both MSB-first and LSB-first data transmission.
- Develop a reusable UVM verification environment.
- Verify data integrity across MOSI and MISO communication paths.
- Measure verification completeness using functional coverage.

## 🏗️ Design Architecture

```mermaid
flowchart TD
    A[APB Master] --> B[APB Slave Interface]
    B --> C[Register Map]
    C --> D[SPI Control Logic]
    D --> E[Baud Rate Generator]
    D --> F[Shift Register]
    E -->|SCLK| G[SPI Slave]
    F -->|MOSI| G
    G -->|MISO| F
    D -->|SS| G
    D --> H[Status and Interrupt Logic]
    H --> C
```

### Design Components

| Component | Description |
|-----------|-------------|
| APB Slave FSM | Handles APB read and write transactions |
| Register Map | Provides access to configuration, data, and status registers |
| SPI Control Logic | Controls SPI transactions and operating modes |
| Baud Rate Generator | Generates the SPI serial clock |
| Shift Register | Performs parallel-to-serial and serial-to-parallel conversion |
| Status Logic | Indicates the operational status of the SPI Master |
| Interrupt Logic | Generates interrupts based on supported events |

## ⚙️ Key Features

- APB slave interface
- Register-based configuration
- Full-duplex SPI communication
- Four SPI operating modes
- Configurable clock polarity (CPOL)
- Configurable clock phase (CPHA)
- MSB-first and LSB-first transmission
- Baud-rate generation
- Status flag monitoring
- Interrupt generation
- UVM-based functional verification
- Scoreboard-based data integrity checking
- Functional coverage collection

## 🔄 SPI Operating Modes

The SPI Master supports all four combinations of Clock Polarity (CPOL) and Clock Phase (CPHA).

| SPI Mode | CPOL | CPHA | Clock Idle State | Sampling Edge | Shifting Edge |
|----------|------|------|------------------|---------------|---------------|
| Mode 0 | 0 | 0 | LOW | Rising | Falling |
| Mode 1 | 0 | 1 | LOW | Falling | Rising |
| Mode 2 | 1 | 0 | HIGH | Falling | Rising |
| Mode 3 | 1 | 1 | HIGH | Rising | Falling |

### Bit Ordering

- **MSB First** — The most significant bit is transmitted first.
- **LSB First** — The least significant bit is transmitted first.

Together, the four SPI modes and two bit-order configurations provide eight operating combinations.

## 🧪 UVM Verification Architecture

The verification environment follows the Universal Verification Methodology (UVM) to provide a modular and reusable testbench.

```mermaid
flowchart TD
    A[UVM Test] --> B[UVM Environment]
    B --> C[APB Agent]
    B --> D[SPI Agent]
    B --> E[Scoreboard]
    B --> F[Functional Coverage]

    C --> G[APB Sequencer]
    C --> H[APB Driver]
    C --> I[APB Monitor]

    D --> J[SPI Sequencer]
    D --> K[SPI Driver]
    D --> L[SPI Monitor]

    G --> H
    J --> K

    H --> M[DUT]
    K --> M

    M --> I
    M --> L

    I --> E
    L --> E
    I --> F
    L --> F
```

### Verification Components

| UVM Component | Responsibility |
|---------------|----------------|
| Transaction | Represents protocol-level transaction data |
| Sequence | Generates stimulus for different operating configurations |
| Sequencer | Coordinates sequence items with the driver |
| Driver | Drives transactions through the interface |
| Monitor | Observes and captures interface activity |
| APB Agent | Handles APB-side verification |
| SPI Agent | Handles SPI-side verification |
| Scoreboard | Compares expected and actual transmitted and received data |
| Functional Coverage | Tracks exercised signals, values, and configurations |
| Environment | Integrates verification components |
| Test | Configures the environment and executes sequences |

## 📋 Verification Scenarios

The verification sequences cover all eight combinations of SPI operating modes and bit ordering.

| Test Case | SPI Mode | CPOL | CPHA | Bit Order |
|-----------|----------|------|------|-----------|
| TC_01 | Mode 0 | 0 | 0 | MSB First |
| TC_02 | Mode 0 | 0 | 0 | LSB First |
| TC_03 | Mode 1 | 0 | 1 | MSB First |
| TC_04 | Mode 1 | 0 | 1 | LSB First |
| TC_05 | Mode 2 | 1 | 0 | MSB First |
| TC_06 | Mode 2 | 1 | 0 | LSB First |
| TC_07 | Mode 3 | 1 | 1 | MSB First |
| TC_08 | Mode 3 | 1 | 1 | LSB First |

## 🔍 Scoreboard Implementation

The scoreboard verifies data integrity across both communication paths.

### MOSI Path Verification

- Captures transmit data written through the APB interface.
- Collects serial data observed on the MOSI line.
- Accounts for the configured bit ordering.
- Compares expected data with observed data.

### MISO Path Verification

- Captures data transmitted by the SPI slave.
- Collects received data through the APB interface.
- Accounts for the configured bit ordering.
- Compares expected and received data.

Any data mismatch is reported through the verification environment for debugging.

## 📊 Functional Coverage

Functional coverage is implemented to evaluate the exercised functionality of the design.

### APB Coverage

- APB control signals
- Read and write operations
- Address ranges
- Data ranges

### SPI Coverage

- SPI interface signals
- Serial clock activity
- MOSI and MISO signal activity
- SPI operating configurations

Functional coverage helps identify untested scenarios and improve verification completeness.

## 📈 Simulation Waveform

The following waveform illustrates the simulation behavior of the APB-based SPI Master.

![APB SPI Master Simulation Waveform](waveform.png)

## 🛠️ Technologies and Methodologies

| Category | Technology |
|----------|------------|
| RTL Design | Verilog HDL |
| Verification Language | SystemVerilog |
| Verification Methodology | UVM |
| Bus Protocol | AMBA APB |
| Serial Communication Protocol | SPI |
| Design Technique | Finite State Machine |
| Verification Technique | Sequence-based verification |
| Data Validation | Scoreboard |
| Coverage | Functional Coverage |

## 💡 Key Learning Outcomes

- AMBA APB protocol implementation
- SPI protocol design and timing analysis
- RTL design using Verilog HDL
- Finite State Machine implementation
- Register-based peripheral configuration
- Serial and parallel data conversion
- UVM testbench architecture
- Sequence and transaction generation
- Agent-based verification
- Scoreboard implementation
- Functional coverage development
- Simulation waveform analysis and debugging

## 🚀 Future Enhancements

- SystemVerilog Assertions (SVA) for protocol compliance
- UVM Register Abstraction Layer (RAL)
- Constrained-random verification
- Automated regression testing
- Code coverage analysis
- Coverage-driven verification closure
- FPGA implementation and hardware validation

## 👨‍💻 Author

**Harsha Sri Naga Vardhan Billa**

Electronics and Communication Engineering

**Areas of Interest**
- VLSI Design
- RTL Design
- Design Verification
- SystemVerilog and UVM
- FPGA Development

---

⭐ If you find this project useful, consider starring the repository.
