# Week 0 Report — Team T04

**Project:** SHAKTI-003 Interrupt Subsystem  
**Team:** T04  
**Focus:** CLINT + PLIC  
**Period:** 21–27 December 2026

## 1. Objectives

- Set up the development environment.
- Install the required FPGA and RISC-V toolchain.
- Build the provided SHAKTI FPGA baseline.
- Verify synthesis, place-and-route and timing.
- Prepare the team repository for interrupt subsystem development.

## 2. Development Environment

**Operating System:** Ubuntu 24.04 LTS (WSL2 on Windows 11)

| Tool | Version |
|---|---|
| YoWASP Yosys | 0.72 |
| YoWASP nextpnr-ice40 | 0.11.1 |
| RISC-V GCC | 13.2.0 |
| Icarus Verilog | 12.0 |
| picocom | 3.1 |
| GNU GCC | 13.3.0 |
| GNU Make | 4.3 |
| Git | 2.43.0 |

Tool availability verified using `make check-tools`.

## 3. FPGA Baseline Build

**Source:** Provided `shakti_vsdfpga` repository  
**Build directory:** `fm_kit`  
**FPGA target:** Lattice iCE40UP5K-SG48  
**Clock target:** 12 MHz

The baseline hardware build was performed using `make hardware`.

Synthesis and place-and-route completed successfully.

### Resource Utilisation

| Resource | Used | Available | Utilisation |
|---|---:|---:|---:|
| Logic Cells | 4365 | 5280 | 82% |
| Block RAM | 20 | 30 | 66% |

### Timing Results

| Parameter | Result |
|---|---:|
| Required Frequency | 12.00 MHz |
| Maximum Frequency | 14.21 MHz |
| Timing Status | PASS |

### Generated Build Files

- `build/base.asc`
- `build/vsd_shakti_top.json`
- `build/synth.log`
- `build/pnr.log`
- `build/seed.mem`

## 4. Repository Setup

The Team T04 repository was cloned successfully.

The existing repository structure includes:

- `docs/irq/`
- `fpga/irq/`
- `fw/common/`
- `verilog/gl/`
- `verilog/includes/`

## 5. Hardware Validation Status

| Validation | Status |
|---|---|
| Tool installation | Complete |
| Tool detection | PASS |
| Baseline synthesis | PASS |
| Place-and-route | PASS |
| 12 MHz timing requirement | PASS |
| Physical FPGA flashing | Pending |
| UART output verification | Pending |
| Board photograph | Pending |

Physical FPGA programming and UART validation are pending because an FPGA Mini board is not currently available.

## 6. Interrupt Subsystem Status

The CLINT and PLIC implementation has not yet started.

Planned work:

- CLINT timer interrupt (`mtime`, `mtimecmp`).
- CLINT software interrupt (`msip`).
- PLIC priority and pending registers.
- Interrupt enable and threshold logic.
- Interrupt claim and completion mechanism.
- Simulation-based verification.

## 7. Conclusion

The development environment and FPGA toolchain have been configured successfully. The provided SHAKTI FPGA baseline has passed synthesis, place-and-route and the 12 MHz timing requirement, achieving a maximum frequency of 14.21 MHz.

Physical FPGA validation and Team T04 interrupt subsystem implementation remain pending.

---

**Team:** T04  
**Project:** SHAKTI-003 Interrupt Subsystem  
**Focus:** CLINT and PLIC
