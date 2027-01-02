# SHAKTI-003 | T04 – Interrupt Subsystem (CLINT & PLIC)

## Project Overview

This repository contains the design, implementation, and verification work of Team T04 for the SHAKTI-003 RISC-V SoC project.

Our team is responsible for developing the interrupt subsystem, focusing on:

- **CLINT (Core Local Interruptor):** Handles timer and software interrupts.
- **PLIC (Platform-Level Interrupt Controller):** Handles external interrupts from peripheral devices.

The objective is to integrate these controllers with the SHAKTI-003 processor and verify their functionality through simulation and FPGA testing.

## Team Details

- **Team:** T04
- **Problem Statement:** PS4 (Part A)
- **Project:** Interrupt Subsystem
- **Focus:** CLINT and PLIC

## Project Objectives

1. Understand the interrupt architecture of the SHAKTI-003 processor.
2. Implement timer and software interrupts using CLINT.
3. Implement external interrupt handling using PLIC.
4. Integrate the interrupt subsystem with the SHAKTI-003 SoC.
5. Verify functionality through Verilog simulation.
6. Develop interrupt-driven applications using C.
7. Test the implementation on the FPGA platform.

## Main Components

### 1. CLINT

CLINT handles local timer and software interrupts.

Registers:

- `mtime` – Timer counter.
- `mtimecmp` – Timer comparison register.
- `msip` – Software interrupt register.

Base Address: `0x0200_0000`

### 2. PLIC

PLIC manages external interrupts from peripheral devices.

Main features:

- Interrupt priority management.
- Interrupt pending status.
- Interrupt enable control.
- Priority threshold.
- Interrupt claim and completion.

Base Address: `0x0C00_0000`

## Development Roadmap

| Week | Planned Work | Expected Result |
|---|---|---|
| Week 0 | Repository setup and baseline SHAKTI SoC build | Toolchain setup and successful baseline build |
| Week 1 | CLINT implementation | Timer interrupt verified in simulation |
| Week 2 | Trap handler and 1 ms timer tick in C | LED toggles every 500 ms |
| Week 3 | PLIC implementation | Two interrupt sources handled according to priority |
| Week 4 | Push-button interrupt and WFI | Interrupt latency measured and recorded |
| Week 5 | Tick-driven scheduler using 2-digit seven-segment display | Display counts from 00 to 99 and all IRQ tests pass |

## Tools and Technologies

- Verilog HDL
- C Programming
- RISC-V GCC
- Icarus Verilog
- GTKWave
- Yosys
- nextpnr
- IceStorm
- Git and GitHub
- Ubuntu on WSL2

## Repository Structure

```text
shakti003-t04-irq/
│
├── README.md
│
└── shakti003/
    ├── docs/
    │   └── irq/
    │       ├── README.md
    │       ├── week0.md
    │       └── week1.md
    │
    ├── fpga/
    │   └── irq/
    │
    ├── fw/
    │   ├── common/
    │   └── irq/
    │
    └── verilog/
        ├── gl/
        ├── includes/
        ├── rtl/
        │   └── irq/
        └── dv/
            ├── irq_clint/
            └── irq_plic/
```

## Current Progress

### Week 0 – Repository Setup and Baseline Build

Completed:

- Repository structure created.
- Required development tools installed.
- SHAKTI SoC baseline build completed successfully.
- Synthesis and place-and-route completed.
- Timing verification passed at 12 MHz.
- Resource utilisation report generated.

### Baseline Build Results

| Parameter | Result |
|---|---:|
| Logic Cells | 4365 / 5280 (82%) |
| Block RAM | 20 / 30 (66%) |
| Maximum Frequency | 14.21 MHz |
| Target Frequency | 12 MHz |
| Timing | PASS |

**Hardware Status:** Physical FPGA flashing, UART verification, and board photograph are pending because the FPGA board is currently unavailable.

The baseline build verifies the supplied SHAKTI SoC. It does not represent the completed CLINT or PLIC implementation.

For detailed setup information, see [Week 0 Report](shakti003/docs/irq/week0.md).

## Implementation Status

- Repository and software toolchain setup: Completed.
- Baseline SHAKTI SoC build: Completed.
- Physical FPGA validation: Pending.
- CLINT implementation: Planned.
- PLIC implementation: Planned.
- Interrupt simulation and verification: Planned.

## Final Goal

Successfully implement and integrate CLINT and PLIC with the SHAKTI-003 processor, verify interrupt functionality through simulation, and demonstrate interrupt-driven applications on the FPGA platform.

---

**Team T04 | SHAKTI-003 | CLINT + PLIC**
