# Half Adder Using Verilog

## Project Description

This project implements a **Half Adder** using Verilog HDL.

A half adder is a combinational digital circuit that adds two 1-bit binary numbers. It produces two outputs:

* **Sum**
* **Carry**

The Sum output is generated using an XOR operation, while the Carry output is generated using an AND operation.

## Logic Equations

```text
Sum   = A XOR B
Carry = A AND B
```

## Truth Table

| A | B | Sum | Carry |
| - | - | --- | ----- |
| 0 | 0 | 0   | 0     |
| 0 | 1 | 1   | 0     |
| 1 | 0 | 1   | 0     |
| 1 | 1 | 0   | 1     |

## Files

```text
half-adder-verilog/
├── half_adder.v
├── half_adder_tb.v
├── expected_output.txt
└── README.md
```

### `half_adder.v`

Contains the Verilog implementation of the half adder.

### `half_adder_tb.v`

Contains the testbench used to verify all possible input combinations.

### `expected_output.txt`

Contains the expected simulation results.

## Requirements

You can simulate this project using:

* Icarus Verilog
* GTKWave (optional, for viewing waveforms)
* Any Verilog-supported simulator such as ModelSim/Questa or Vivado

## Running the Simulation

### Using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o half_adder_sim half_adder.v half_adder_tb.v
```

Run the simulation:

```bash
vvp half_adder_sim
```

The terminal should display:

```text
=================================
       HALF ADDER TESTBENCH
=================================
 A  B  |  Sum  Carry
--------------------
 0  0  |   0     0
 0  1  |   1     0
 1  0  |   1     0
 1  1  |   0     1
--------------------
Simulation completed.
```

## Working Principle

The half adder has two 1-bit inputs, `A` and `B`.

When both inputs are different, the Sum is `1` and Carry is `0`.

When both inputs are `1`, the binary addition is:

```text
  1
+ 1
---
 10
```

Therefore:

```text
Sum   = 0
Carry = 1
```

## Applications

Half adders are basic building blocks used in:

* Full adders
* Arithmetic Logic Units (ALUs)
* Binary arithmetic circuits
* Digital processors
* Computer hardware

## Conclusion

The Half Adder was successfully designed and verified using Verilog HDL. The testbench checks all four possible combinations of the two input signals and produces the expected Sum and Carry outputs.
