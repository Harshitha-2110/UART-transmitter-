# UART-transmitter-
UART Transmitter – Verilog

Description

A UART (Universal Asynchronous Receiver/Transmitter) transmitter designed in Verilog HDL to convert 8-bit parallel data into a serial data stream using start, data, and stop bits.

 Features

- 8-bit data transmission
- 1 start bit
- 1 stop bit
- LSB-first transmission
- Configurable clock and baud rate
- "busy" signal to indicate transmission status
- Synthesizable Verilog RTL

UART Frame Format

Idle | Start | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | Stop | Idle
  1     0     LSB ---------------------------> MSB    1

 Inputs

Signal| Description
"clk"| System clock
"rst"| Active-high reset
"tx_start"| Starts transmission
"tx_data[7:0]"| 8-bit parallel data

Outputs

Signal| Description
"tx"| Serial UART output
"busy"| High while transmission is in progress

 Working

1. The transmitter remains in the idle state with "tx = 1".
2. When "tx_start" is asserted, a start bit ("0") is transmitted.
3. The 8 data bits are transmitted from LSB to MSB.
4. A stop bit ("1") is transmitted.
5. The transmitter returns to the idle state.

 Tools

- Verilog HDL
- Icarus Verilog / ModelSim / Vivado
- GTKWave for waveform viewing

 Simulation

Using Icarus Verilog:

iverilog -o uart_sim uart_tx.v uart_tx_tb.v
vvp uart_sim

To view the waveform:

gtkwave uart_tx.vcd

Expected Result

The simulation should show the UART "tx" signal transmitting:

Start → D0 → D1 → D2 → D3 → D4 → D5 → D6 → D7 → Stop

For example, when transmitting "8'b10101010", the data bits are sent LSB first.

 Files

- "uart_tx.v" – UART transmitter RTL design
- "uart_tx_tb.v" – Verilog testbench
- "README.md" – Project documentation

 Applications

- Serial communication
- FPGA-based embedded systems
- Microcontroller interfaces
- Digital communication projects

 Author: Harshitha 
