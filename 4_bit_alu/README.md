# 4-Bit ALU in Verilog

A modular, combinational 4-bit Arithmetic Logic Unit (ALU) implemented in Verilog HDL and verified with a self-checking testbench using **Icarus Verilog** and **GTKWave**.

## Architecture

The design is partitioned into clean, reusable submodules instantiated in parallel at the top level (`ALU_4bit_circ`), with a `mode`-controlled multiplexer selecting the final output:

- **`FA`** – 4-bit adder with carry-in (`A + B + cin`)
- **`FS`** – 4-bit subtractor with borrow-in (`A - B - cin`)
- **`arithmetic`** – Arithmetic unit (add, subtract, increment `A`, increment `B`)
- **`logical_op`** – Bitwise logic unit (`OR`, `AND`, `XOR`, `NOT`)
- **`shift`** – Combinational 1-bit logical shift unit (left/right on `A` and `B`)
- **`ALU_4bit_circ`** – Top-level ALU integrating all units

## Port Description

| Signal | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `A`, `B` | Input | `[3:0]` | 4-bit data operands |
| `cin` | Input | `1` | Carry-in / borrow-in for arithmetic operations |
| `mode` | Input | `[1:0]` | Selects functional unit (`arithmetic`, `logical`, `shift`, `pass`) |
| `sel` | Input | `[1:0]` | Selects specific operation within the active unit |
| `y` | Output | `[4:0]` | 5-bit ALU result (`y[4]` holds the carry/borrow bit for arithmetic operations; zero-padded for logic/shift) |

## Operation Table

| `mode` | Unit | `sel` | Operation | Description |
| :---: | :--- | :---: | :--- | :--- |
| `2'b00` | Arithmetic | `2'b00` | `A + B + cin` | Addition |
| `2'b00` | Arithmetic | `2'b01` | `A - B - cin` | Subtraction |
| `2'b00` | Arithmetic | `2'b10` | `A + 1 + cin` | Increment A |
| `2'b00` | Arithmetic | `2'b11` | `B + 1 + cin` | Increment B |
| `2'b01` | Logical | `2'b00` | `A \| B` | Bitwise OR |
| `2'b01` | Logical | `2'b01` | `A & B` | Bitwise AND |
| `2'b01` | Logical | `2'b10` | `A ^ B` | Bitwise XOR |
| `2'b01` | Logical | `2'b11` | `~A` | Bitwise NOT A |
| `2'b10` | Shift | `2'b00` | `A << 1` | Logical Left Shift A |
| `2'b10` | Shift | `2'b01` | `A >> 1` | Logical Right Shift A |
| `2'b10` | Shift | `2'b10` | `B << 1` | Logical Left Shift B |
| `2'b10` | Shift | `2'b11` | `B >> 1` | Logical Right Shift B |
| `2'b11` | Pass | `XX` | `A` | Pass Operand A |

> **Note on Output Width:** `y` is 5 bits wide (`[4:0]`) to preserve the full mathematical result when 4-bit arithmetic operations produce a carry or borrow out of the MSB. In logic, shift, and pass modes, `y[4]` is padded with `1'b0`.

## Files

- `ALU_4bit_circ_1.v` – RTL design containing `FA`, `FS`, `arithmetic`, `logical_op`, `shift`, and `ALU_4bit_circ`
- `tb_ALU_4bit_circ_1.v` – Self-checking testbench sweeping all 16 `mode`/`sel` combinations plus a `cin = 1` test

## How to Simulate

Make sure **Icarus Verilog** (`iverilog`) and **GTKWave** are installed, then run:

```bash
iverilog -Wall -o alu_sim ALU_4bit_circ.v tb_ALU_4bit_circ.v
vvp alu_sim
gtkwave alu_4bit.vcd
```
## Terminal output
![image](./terminal_output.png)
