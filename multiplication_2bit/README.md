#  2-bit multiplication
  2 two bit inputs multiplied to get a 4 bit output
## Repository structure
| File | Description |
| :--- | :--- |
| `multip_2bit.v` | RTL design containing the `half adder` and `multiplication` module|
| `tb_multip_2bit.v` | Testbench generating all possible inputs and outputs with 10 ns delay,monitoring, and VCD waveform output |
| `output.png` | GTKWave simulation waveform screenshot (`0 ns` to `160 ns`) |
| `terminal_output.png` | Terminal output screenshot after running vvp command|

## Design Overview

### Module Ports (`multip_2bit`)
| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `a` | Input | 2 bit | input a to multiply |
| `b` | Input | 2 bit | input b to multiply |
| `product` | Output | 4 bits (`[3:0]`) | 4-bit binary counter output (`0` to `9` ) |
### Module Ports (`half_adder_1bit_a`)
module `half_adder_1bit_a` : It is used inside module multip_bit to calculate sum and carr when two bits are added.
| Port  | Direction | Width | Description |
| :---  | :--- | :--- | :--- |
|`a`,`b`|input|1 bit each | inputs for half adder|
|  `s`  |ouput|1bit    | output sum|
|   `c` |output|1 bit   | output carry|


### Run Commands

```bash
# Compile design and testbench
iverilog -Wall -o mult_sim multip_2bit.v tb_multip_2bit.v

# Run simulation
vvp mult_sim

# Open waveform in GTKWave
gtkwave multip_bit.vcd
```
## Output images 

### Terminal output
![terminal image](./terminal_output.png)
### GTKWave output
![output image](./output.png)