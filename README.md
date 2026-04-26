# fpga-rtl-collection

A collection of hardware design implementations in Verilog and SystemVerilog, covering custom floating-point arithmetic, a pipelined RISC processor, and a configurable cache simulator. Each design is fully simulated with testbenches and targeted at FPGA synthesis with Xilinx Vivado.

## Contents

| Folder | Description | Language |
|--------|-------------|----------|
| [`fp8-core/`](./fp8-core/) | 8-bit floating-point multiplier, adder, and dot product engine | Verilog + Python |
| [`risc-pipeline/`](./risc-pipeline/) | 5-stage pipelined RISC processor | Verilog |
| [`cache-sim/`](./cache-sim/) | Configurable set-associative cache simulator with performance analysis | Verilog + Python + R |

---

## fp8-core

Implements a custom 8-bit floating-point format `[sign(1) | exponent(3) | mantissa(4)]` with bias = 3. Includes a pipelined multiplier, pipelined adder, and a 12-element dot product engine that orchestrates both units across dual clock domains. A Python reference model validates the RTL against software-computed results.

→ [See fp8-core README](./fp8-core/README.md)

---

## risc-pipeline

A 5-stage in-order RISC processor pipeline: Fetch → Decode → Execute → Memory → Writeback. Implements branch resolution via PC select, a separate memory module, and a top-level integration module. Includes two testbenches for unit and integration-level verification.

→ [See risc-pipeline README](./risc-pipeline/README.md)

---

## cache-sim

A fully parameterized set-associative cache simulator in Verilog, supporting configurable cache size, block size, and associativity (direct-mapped through fully associative). Replays a 1.5M-entry address trace and reports hit rate and miss rate. Python and R scripts generate performance graphs across parameter sweeps.

→ [See cache-sim README](./cache-sim/README.md)

---

## Tools

- **Xilinx Vivado** — synthesis, implementation, and simulation
- **Python 3** — FP8 reference model, cache analysis scripts
- **R** — cache performance graphing (`graphs.r`)
- **Any Verilog simulator** — ModelSim, Questa, VCS, Xcelium, or Vivado Simulator
