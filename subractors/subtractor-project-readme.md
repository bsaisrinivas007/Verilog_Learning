# Verilog Subtractors (1-bit & 4-bit)

This project implements a **1-bit Full Subtractor** (`subractor_1bit.v`) and cascades four instances of it to build a **4-bit Ripple Borrow Subtractor** (`subractor_4bit.v`), verified using an exhaustive self-checking testbench (`tb_subractor_4bit.v`) in Icarus Verilog (`iverilog`) and GTKWave.

## Project Structure

```text
subractors/
├── subractor_1bit.v      # 1-bit Full Subtractor module (dataflow)
├── tb_subractor_1bit.v   # Testbench for 1-bit subtractor
├── subractor_4bit.v      # 4-bit Ripple Borrow Subtractor (structural)
├── tb_subractor_4bit.v   # Exhaustive 512-case self-checking testbench
└── README.md             # Project documentation
```

## Architecture & Logic

### 1. 1-bit Full Subtractor (`subractor_1bit.v`)

Subtracts three single-bit inputs (`a - b - bin`) and produces a difference (`diff`) and borrow-out (`cout`).

* **Boolean Expressions:**
  * $\text{diff} = a \oplus b \oplus b_{\text{in}}$
  * $\text{cout} = (\overline{a} \cdot b) + (\overline{a \oplus b} \cdot b_{\text{in}})$

### 2. 4-bit Ripple Borrow Subtractor (`subractor_4bit.v`)

Cascades four `subractor_1bit` instances (`s1` through `s4`) from the Least Significant Bit (`[0]`) to the Most Significant Bit (`[3]`). Internal wires `c1`, `c2`, and `c3` propagate the borrow from each stage to the next.

| Stage | Inputs | Outputs |
| :---: | :--- | :--- |
| **s1 (LSB)** | `a[0]`, `b[0]`, `bin` | `diff[0]`, `c1` |
| **s2** | `a[1]`, `b[1]`, `c1` | `diff[1]`, `c2` |
| **s3** | `a[2]`, `b[2]`, `c2` | `diff[2]`, `c3` |
| **s4 (MSB)** | `a[3]`, `b[3]`, `c3` | `diff[3]`, `cout` |

## Simulation Instructions

Ensure **Icarus Verilog** (`iverilog`) and **GTKWave** are installed, then run the commands below from inside the `subractors/` directory.

### Run 4-bit Subtractor (Compile, Simulate & View Waveforms)

```bash
iverilog -Wall -o sub4.out subractor_1bit.v subractor_4bit.v tb_subractor_4bit.v && vvp sub4.out && gtkwave subractor_4bit.vcd
```

### Run 1-bit Subtractor Only

```bash
iverilog -Wall -o sub1.out subractor_1bit.v tb_subractor_1bit.v && vvp sub1.out && gtkwave subractor_1bit.vcd
```

> **Tip:** Append `&` to the end of the `gtkwave` command if you want to keep using the terminal while the waveform viewer is open.

## Verification

The `tb_subractor_4bit.v` testbench exhaustively tests all **512 input combinations** ($16 \times 16 \times 2$):

* `a`: `0` to `15` (4-bit)
* `b`: `0` to `15` (4-bit)
* `bin`: `0` and `1`

It compares `{cout, diff}` against the 5-bit expected result `{1'b0, a} - {1'b0, b} - {4'b0000, bin}` using case inequality (`!==`) to catch both logic mismatches and `x`/`z` states.

```text
PASS: All 512 combinations matched!
```
### Outputs
#### 1 bit subractor(bin=0)

![output2](./subractor_1bit_terminal.png)
![output](./subractor_1bit_output.png)