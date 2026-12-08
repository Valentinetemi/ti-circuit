# TI: first circuit

Start here before using EEG. The task is to turn four signed numbers into one
unsigned number: the average of their magnitudes, rounded down.

## Run it

With Icarus Verilog installed, unzip this folder, open a terminal in it and run:

```sh
iverilog -g2012 -s tb_ti_magnitude -o ti_sim ti_magnitude.v tb_ti_magnitude.v
vvp ti_sim
```

The first test checks that (-4, 2, -6, 0) becomes (4 + 2 + 6 + 0) / 4 = 3.
The testbench also checks zeros, rounding, and the largest negative input.
The testbench is simulation code; only ti_magnitude.v describes hardware.

## Try it yourself

In the testbench, add check(-8, 1, 2, -1, 3); before $finish. Run it again.
Then change a sample, calculate the expected result by hand and update the check.

Next: group prerecorded EEG samples into blocks, use the same input scale on both
sides, and compare the Verilog output to a Python calculation. This starter only
measures magnitude; it does not decode imagery or connect to a person.
