# cache-sim

A fully parameterized set-associative cache simulator implemented in Verilog. Supports configurable cache size, block size, and associativity. Replays a 1.5M-entry memory address trace and reports hit rate and miss rate. Python and R scripts generate performance graphs across parameter sweeps.

## Architecture

The cache implements a standard set-associative organization:

```
Address (32-bit)
  ┌──────────┬───────────┬──────────┐
  │  Tag     │   Index   │  Offset  │
  └──────────┴───────────┴──────────┘

Sets = (Cache Size) / (Block Size × Associativity)
Index width  = log₂(Sets)
Offset width = log₂(Block Size)
Tag width    = 32 - Index width - Offset width
```

## Parameters

| Parameter | Default | Description |
|-----------|---------|-------------|
| `CACHE_SIZE` | 8192 bytes | Total cache capacity |
| `BLOCK_SIZE` | 32 bytes | Bytes per cache line |
| `ASSOCIATIVITY` | 4 ways | Number of ways per set |

All three parameters are overridable at instantiation, enabling sweeps across cache sizes, block sizes, and associativity levels without changing RTL.

## Modules

### `cache_sim.v`

| Port | Direction | Description |
|------|-----------|-------------|
| `clk` | Input | System clock |
| `rst` | Input | Synchronous reset |
| `valid` | Input | Address valid strobe |
| `addr[31:0]` | Input | 32-bit memory access address |
| `hit` | Output | High if current access is a cache hit |
| `total_accesses[31:0]` | Output | Running count of all accesses |
| `total_hits[31:0]` | Output | Running count of hits |

### `tb_cache_sim.v`

Drives the cache with the address trace from `addr_trace.txt` (1,500,000 entries). Reports `total_accesses`, `total_hits`, hit ratio, and miss rate at simulation end via `$display`.

## Performance Results

Results from replaying `addr_trace.txt` (1.5M accesses, 32-byte blocks, 4-way associativity):

| Cache Size | Hit Rate | Miss Rate |
|------------|----------|-----------|
| 16 KB | 86.64% | 13.36% |
| 32 KB | 90.53% | 9.47% |
| 64 KB | 93.56% | 6.44% |
| 128 KB | 95.21% | 4.79% |

Effect of block size (8 KB cache, 4-way):

| Block Size | Hit Rate | Miss Rate |
|------------|----------|-----------|
| 16 bytes | 82.90% | 17.10% |
| 32 bytes | 81.04% | 18.96% |
| 64 bytes | 79.00% | 21.00% |
| 128 bytes | 75.21% | 24.79% |

Effect of associativity (8 KB cache, 32-byte blocks):

| Ways | Hit Rate | Miss Rate |
|------|----------|-----------|
| 1 (direct-mapped) | 85.64% | 14.36% |
| 2 | 84.34% | 15.66% |
| 4 | 81.04% | 18.96% |
| 8 | 77.50% | 22.50% |
| 256 (fully assoc.) | 20.59% | 79.41% |

## File Structure

```
cache-sim/
├── cache_sim.v           # Parameterized cache RTL
├── tb_cache_sim.v        # Testbench: drives addr_trace, reports hit/miss
├── addr_trace.txt        # 1.5M memory address trace (32-bit hex addresses)
├── cache_sim_graphing.py # Python: parse results and generate graphs
└── graphs.r              # R: statistical plots across parameter sweeps
```

## Requirements

- Verilog-2001 compatible simulator (Vivado Simulator, ModelSim, VCS, Questa, Xcelium)
- Python 3 with `matplotlib` (for `cache_sim_graphing.py`)
- R with `ggplot2` (for `graphs.r`)

## Running Simulation

```bash
# Example with iverilog
iverilog -o sim cache_sim.v tb_cache_sim.v && vvp sim

# Example with Vivado xvlog
xvlog cache_sim.v tb_cache_sim.v
xelab tb_cache_sim -s sim
xsim sim --runall
```

To sweep parameters, override at compile time:

```bash
iverilog -o sim_32k \
  -pCACHE_SIZE=32768 -pBLOCK_SIZE=32 -pASSOCIATIVITY=4 \
  cache_sim.v tb_cache_sim.v && vvp sim_32k
```
