# 10-bit PRBS Generator (LFSR) on Basys 3

Course project for **Digital Circuit Design** (Цифрова схемотехника), Technical University of Sofia, 2025.

A pseudo-random binary sequence (PRBS) generator built as a 10-bit linear feedback shift register (LFSR). It runs on a Digilent **Basys 3** board (Artix-7 XC7A35T) and is written in **VHDL** with **AMD Vivado**.

## Features

- A 10-bit right-shifting LFSR with feedback `reg_q(0) ⊕ reg_q(3)` (primitive polynomial `x^10 + x^7 + 1`). It gives a maximum-length sequence of **2^10 − 1 = 1023** states.
- Two clock modes, chosen with a switch (`CLK_S`):
  - **Auto**: the board's 100 MHz oscillator divided by 10.
  - **Manual**: one step per press of a push-button (`CLK_MAN`).
- An asynchronous clear (`CLR`) that loads the seed `0000000001`, so the register never gets stuck at all zeros.
- The low 8 bits of the register (`Q[7:0]`) go to LEDs LD0–LD7. The serial output `Y` goes to PMOD JB for an oscilloscope.

## Board

![Basys 3](docs/images/Basys3.png)

| Signal    | Basys 3 resource    | Pin |
|-----------|---------------------|-----|
| `CLK_A`   | 100 MHz oscillator  | W5  |
| `CLK_S`   | Switch SW0          | V17 |
| `CLR`     | Switch SW13         | U1  |
| `CLK_MAN` | Button BTNC         | U18 |
| `Q[7:0]`  | LEDs LD0–LD7        | U16, E19, U19, V19, W18, U15, U14, V14 |
| `Y`       | PMOD JB[0]          | A14 |

## Results

### RTL schematic (Vivado)

The schematic shows the ÷10 clock divider, the clock-select multiplexers, the 10-bit register and the XOR feedback.

![RTL schematic](docs/images/RTL.png)

### Resource utilization

| Resource | Used | Available | %      |
|----------|------|-----------|--------|
| LUT      | 44   | 20 800    | 0.21 % |
| FF       | 44   | 41 600    | 0.11 % |
| I/O      | 13   | 106       | 12.26 % |
| BUFG     | 1    | 32        | 3.13 % |

![Utilization](docs/images/utilization.png)

## Repository layout

```
docs/
  report.pdf      Full project report (in Bulgarian)
  images/         Figures used in this README
src/psdp10.vhd            VHDL design (top level)
constraints/const.xdc     Basys 3 pin constraints
bitstream/psdp10.bit      Prebuilt bitstream
```

## Build

1. In Vivado, create an RTL project for part `xc7a35tcpg236-1` (the Basys 3).
2. Add `src/psdp10.vhd` and `constraints/const.xdc`.
3. Run Synthesis, then Implementation, then Generate Bitstream.
4. Open the Hardware Manager and program the Basys 3.

If you only want to try it on a board, program `bitstream/psdp10.bit` directly in the Hardware Manager.

## Author

Asen Popov, KSI, group 44
