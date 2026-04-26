# fp8-core

A custom 8-bit floating-point arithmetic library implemented in Verilog. Includes a pipelined multiplier, pipelined adder, and a 12-element dot product engine with dual-clock-domain management. A Python reference model is included for software-level verification.

## Floating-Point Format

All operands use a custom FP8 encoding:

```
[ sign (1 bit) | exponent (3 bits) | mantissa (4 bits) ]
```

- **Bias:** 3 (exponent bias for normalized numbers)
- **Implicit leading 1** added to mantissa for normalized values
- **Special cases:** overflow → infinity `{sign, 3'b111, 4'b0}`, underflow → zero

## Modules

### `FP8.v` — Core Arithmetic Units

**`fp8_multiplier`** — 4-stage pipelined multiplier

| Stage | Operation |
|-------|-----------|
| 1 | Register inputs, extract sign/exponent/mantissa fields |
| 2 | Multiply mantissas (5×5 → 10-bit), add exponents with bias adjustment |
| 3 | Normalize result, detect overflow/underflow, pack output |
| 4 | Register final result |

**`fp8_adder`** — 3-stage pipelined adder

| Stage | Operation |
|-------|-----------|
| 1 | Register inputs, align mantissas by right-shifting the smaller exponent |
| 2 | Add or subtract aligned mantissas, determine result sign |
| 3 | Normalize, handle overflow/underflow, pack output |

**`fp8_dot_product`** — 12-element dot product (sequential, single clock)

Iterates over two 12-element FP8 vectors using an index counter. Each cycle feeds one element pair through the multiplier, then accumulates via the adder. Result is ready after 12 iterations.

---

### `fp8-final/top.v` — Extended Design with Clock Domains

An improved top-level that separates the multiplier/adder (fast clock) from the dot product controller (slow clock) using a clock divider.

**`clock_divider`**

| Output | Relationship to `clk_in` |
|--------|--------------------------|
| `clk_fast` | Toggles every input cycle (2× input frequency) |
| `clk_slow` | Toggles every 6 input cycles (6× slower) |

**`fp8_dot_product_25`** — 12-element dot product with dual-clock control

- Accepts two 96-bit flat vectors (`12 × 8 bits` each)
- Unpacks vectors via `generate` blocks
- Dot product FSM runs on `clk_slow`; multiplier and adder run on `clk_fast`
- After all 12 elements are processed, the result is latched to `dp_result_25`

**`top`** — Integration module

Instantiates `clock_divider` and `fp8_dot_product_25`. Exposes flat 96-bit vector inputs and an 8-bit result output.

**Testbench (`tb_top`)**

- Clock: 3 MHz (`clk_in`), 333 ns period
- Applies reset for 1 µs, then drives pre-defined 12-element FP8 test vectors
- Waits 24 µs for result (12 slow-clock cycles)
- Monitors `dp_result_25` and prints via `$display`

## File Structure

```
fp8-core/
├── FP8.v              # fp8_multiplier, fp8_adder, fp8_dot_product modules
├── FP8.py             # Python reference model for FP8 arithmetic verification
└── fp8-final/
    └── top.v          # clock_divider, fp8_dot_product_25 (dual-clock), top, tb_top
```

## Requirements

- Verilog-2001 compatible simulator (Vivado Simulator, ModelSim, VCS, Questa, Xcelium)
- Python 3 (for `FP8.py` reference model)
- Xilinx Vivado (optional, for synthesis and timing analysis)
