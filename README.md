# Traffic Signal Controller Verilog Model
## What does this kind of FSM do?
- A traffic signal controller is a Finite State Machine that controls the signals at an intersection between a highway and a country road
- The highway signal defaults to green and the country signal defaults to red
- When a car is detected on the country road (sig=1), the FSM transitions through a timed sequence to give the country road a green signal
- When the car leaves (sig=0), the FSM transitions back to the default state giving the highway green again
- The FSM uses a countdown timer to hold each intermediate state for a defined number of clock cycles before transitioning

## What are the states?
- S0 -- Highway green, country red (default state)
- S1 -- Both yellow (transition state)
- S2 -- Highway red, country green

## What kind of input/output does this code have?
- For the inputs, there is a clkin or clock signal, a reset pin, and a sig pin to detect a car on the country road
- For the outputs, there is a 3-bit hwy_sig pin for the highway signal and a 3-bit cnt_sig pin for the country signal
- The output encoding is RED=3'b001, GRE=3'b010, YEL=3'b100

## Project source files
- Traffic_Signal_FSM.v -- The main source verilog file containing the FSM module
- testbench.v -- testbench file for the given source file, also in order to view the waveform using gtkwave, "$dumpfile("sim.vcd")" and "$dumpvars(0,testbench);" these 2 lines of code are there in every initial block in the testbench
- netlist.v -- gate-level netlist generated using yosys

## Simulate
- In order to simulate this project, you need to run the following commands in IcarusVerilog
- iverilog -g2012 -o sim.vvp testbench.v signal_controller.v
- vvp sim.vvp
- gtkwave sim.vcd

## Synthesize
- In order to obtain a gate-level netlist using yosys you need to run the following commands
- yosys -p "read_verilog signal_controller.v; hierarchy -check -top signal_controller; proc; opt; memory; opt; fsm; opt; splitnets -ports; opt; techmap; opt; write_verilog netlist.v"

## What I learnt?
- Designed a complete two-always FSM with separate sequential, next state logic, and output decode blocks
- Learnt the shadow register pattern for handling timed transitions without multiple drivers
- Understood why combinational defaults are necessary to prevent latch inference
- Practiced state encoding by concatenating output values directly into the state register
- Debugged common FSM mistakes including underflow on timer, combinational loops, and multiple drivers on the same reg
