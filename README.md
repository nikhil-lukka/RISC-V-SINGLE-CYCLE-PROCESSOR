# RISC-V-SINGLE-CYCLE-PROCESSOR
# Single-Cycle RISC-V Processor on Basys 3

A simple 32-bit single-cycle RISC-V (RV32I) processor written in Verilog and run on the Basys 3 FPGA board. The demo program calculates the Fibonacci series and shows the result on the 7-segment display.

Based on Chapter 7 of *Digital Design and Computer Architecture, RISC-V Edition* (Harris & Harris).

## What it does

- Runs one full instruction in every clock cycle
- Reads the program from `MEMO.mem`
- Shows register `x1` in decimal on the 4-digit display
- Runs at about 1 Hz so you can see each step

## Block diagram

```
PC -> Instruction Memory -> Decoder -> Control Unit
                               |            |
                               v            v
                         Register File -> ALU -> Data Memory -> Result Mux
                               ^                                    |
                               |____________________________________|

PC + 4  /  PC + Immediate  ->  PC Mux  ->  next PC
```

## Folder structure

| File | What it does |
|---|---|
| `top.v` | Top module, connects the processor to the clock divider and display |
| `processor.v` | Connects all the processor blocks together |
| `progcounter.v` | Program counter (PC) |
| `pcplu4.v` | Adds 4 to the PC |
| `pctarget.v` | Adds the immediate to the PC (branch / jump target) |
| `pcmux.v` | Chooses the next PC |
| `instructionmemory.v` | Stores the program (loads `MEMO.mem`) |
| `instructiondecoder.v` | Splits the instruction into fields |
| `register_file.v` | 32 registers (x0 to x31) |
| `extender.v` | Makes the 32-bit immediate |
| `ctrl_unit.v` | Control unit (main decoder + ALU decoder) |
| `maindecoder.v` | Creates control signals from the opcode |
| `aludecoder.v` | Creates the ALU control code |
| `alumux.v` | Chooses the second ALU input |
| `ALUcontrol.v` | The ALU |
| `datamemory.v` | Data memory |
| `result_mux.v` | Chooses the value written back to a register |
| `clockdivider.v` | Slows the 100 MHz clock to about 1 Hz |
| `bcdconv.v` | Converts binary to decimal digits |
| `display.v` | Controls the 4 digits of the display |
| `sevensegment.v` | Converts a digit to 7-segment signals |
| `MEMO.mem` | Program in machine code (Fibonacci) |
| `*.xdc` | Basys 3 pin constraints |

## The demo program (Fibonacci)

`MEMO.mem` has 6 instructions:

| Address | Machine code | Instruction |
|---|---|---|
| 0x00 | `00100093` | `addi x1, x0, 1` |
| 0x04 | `00000113` | `addi x2, x0, 0` |
| 0x08 | `002081B3` | `add x3, x1, x2` |
| 0x0C | `00008133` | `add x2, x1, x0` |
| 0x10 | `000180B3` | `add x1, x3, x0` |
| 0x14 | `FF5FF06F` | `jal x0, -12` (back to 0x08) |

The processor is general. Fibonacci runs only because of this file. Change `MEMO.mem` to run a different program.

## How to run

1. Open Vivado and create a new project for the Basys 3 board (part `xc7a35tcpg236-1`).
2. Add all the `.v` files, `MEMO.mem` and the `.xdc` file to the project.
3. Run Synthesis, then Implementation, then Generate Bitstream.
4. Connect the board with a USB cable and open Hardware Manager.
5. Program the device with the generated `.bit` file.

If you change `MEMO.mem`, run all the steps again.

## Board connections

| Item | Basys 3 |
|---|---|
| Clock | 100 MHz clock (W5) |
| Reset | Switch SW0 (V17), keep it **down** to run |
| Output | 4-digit 7-segment display |

## What you should see

Put SW0 down. The display shows `x1`:

`0001`, `0001`, `0002`, `0003`, `0005`, `0008`, `0013`, `0021`, `0034`, `0055`, `0089`, `0144` ... up to `6765`.

- It changes about every 4 seconds (one loop = 4 instructions at 1 Hz).
- Only 4 digits fit, so after 9999 the display shows the last 4 digits only (10946 shows as `0946`).
- Move SW0 up and down to restart.

## Supported instructions

R-type (add, sub, and, or, ...), I-type (addi, ...), lw, sw, branches, jal.

## Known issues

- `ALUcontrol.v`: the `zero` flag is not driven yet, and the branch codes do not match `aludecoder.v`. Branch instructions (beq, bne) will not work until this is fixed. Fibonacci does not use branches.
- Only 4 digits are shown, so values above 9999 wrap around.

## Authors

- Lukka Nikhil Chandra
- Saini Nikish Raj
