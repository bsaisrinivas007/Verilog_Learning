# 4-Bit Asynchronous (Ripple) Up-Counter in Verilog

A structural 4-bit binary asynchronous (ripple) up-counter implemented in Verilog HDL using positive-edge-triggered D flip-flops, verified with Icarus Verilog and GTKWave.

## Repository Structure

| File | Description |
| :--- | :--- |
| `ripple_counter.v` | RTL design containing the `d_ff` flip-flop module and the 4-bit structural `ripple_counter` top module |
| `tb_ripple_counter.v` | Testbench generating a 10 ns clock, reset stimulus, console monitoring, and VCD waveform output |
| `ripple_counter_4bit.png` | GTKWave simulation waveform screenshot (`0 ns` to `182 ns`) |

## Design Overview

### Module Ports (`ripple_counter`)

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 bit | External clock input (drives LSB stage `ff0`) |
| `rst` | Input | 1 bit | Active-high reset |
| `q` | Output | 4 bits (`[3:0]`) | 4-bit binary counter output (`0` to `15` / `0x0` to `0xF`) |

### Architecture
- **Flip-Flop (`d_ff`):** Positive-edge-triggered D flip-flop with active-high reset (`q <= 1'b0`) and a combinational inverted output (`assign qbar = ~q;`) so each stage infers a single flip-flop.
- **Toggle Configuration:** Each stage feeds its own `qbar` back into its `d` input, toggling on every rising edge of its clock input.
- **Ripple Chaining (Up-Counter):** Only `ff0` (`q[0]`, LSB) receives the external `clk`. Each subsequent stage (`ff1`–`ff3`) is clocked by the previous stage's `qbar` (`qbar[0]`–`qbar[2]`). Because `qbar[i]` rises (`0 → 1`) whenever `q[i]` falls (`1 → 0`), the circuit counts upward from `0000` to `1111` (MOD-16) and rolls over back to `0000`.

## Simulation & Verification

### Prerequisites
- [Icarus Verilog](http://iverilog.icarus.com/) (`iverilog`, `vvp`)
- [GTKWave](http://gtkwave.sourceforge.net/) (for viewing `.vcd` waveforms)

### Run Commands

```bash
# Compile design and testbench
iverilog -o ripple_sim ripple_counter.v tb_ripple_counter.v

# Run simulation
vvp ripple_sim

# Open waveform in GTKWave
gtkwave ripple_counter.vcd
