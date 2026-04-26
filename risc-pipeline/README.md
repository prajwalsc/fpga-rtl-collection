# risc-pipeline

A 5-stage in-order RISC processor pipeline implemented in Verilog. The design covers the full Fetch → Decode → Execute → Memory → Writeback path, with a separate memory module and two testbenches for verification.

## Pipeline Stages

```
┌────────┐    ┌────────┐    ┌─────────┐    ┌────────┐    ┌───────────┐
│ Fetch  │───>│ Decode │───>│ Execute │───>│ Memory │───>│ Writeback │
└────────┘    └────────┘    └─────────┘    └────────┘    └───────────┘
```

### Fetch (`pipeline.v` — `fetch` module)

- Maintains a 32-bit Program Counter (PC), initialized to `0x00000000`
- Supports PC select (`PC_sel`) for branch/jump resolution — selects between sequential PC+4 and a branch target
- Drives memory read address (`mra_i`) and passes `NPC` and `IR` downstream
- Updates on the positive edge of `clk`; resets all outputs to zero on `rst`

## Modules

| File | Description |
|------|-------------|
| `pipeline.v` | Fetch stage — PC management, IR register, branch select |
| `Proc.v` | Core processor datapath — decode, execute, writeback logic |
| `mem.v` | Instruction and data memory |
| `Top.v` | Top-level integration — connects all pipeline stages and memory |
| `tb.v` | Testbench — directed test stimulus for pipeline verification |
| `tbw.v` | Waveform testbench — extended stimulus with waveform dumping |
| `test.v` | Additional test cases |

## File Structure

```
risc-pipeline/
├── pipeline.v    # Fetch stage: PC, NPC, IR, branch select
├── Proc.v        # Processor datapath: decode, execute, writeback
├── mem.v         # Memory: instruction fetch and data load/store
├── Top.v         # Top-level: integrates all stages and memory
├── tb.v          # Testbench: directed stimulus
├── tbw.v         # Testbench: waveform-focused stimulus
└── test.v        # Additional test vectors
```

## Requirements

- Verilog-2001 compatible simulator (Vivado Simulator, ModelSim, VCS, Questa, Xcelium)
- Xilinx Vivado (optional, for synthesis and resource estimation)

## Running Simulation

Compile all source files together and run `tb` or `tbw` as the top-level simulation module:

```bash
# Example with iverilog
iverilog -o sim pipeline.v Proc.v mem.v Top.v tb.v && vvp sim

# Example with Vivado xvlog
xvlog pipeline.v Proc.v mem.v Top.v tb.v
xelab tb -s sim
xsim sim --runall
```
