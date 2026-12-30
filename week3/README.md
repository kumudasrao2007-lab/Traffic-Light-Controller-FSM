Week 3 – Traffic Light Controller with Pedestrian Crossing

1. Project Overview

This project implements a two-road traffic light controller with pedestrian crossing functionality using Verilog HDL.

The system controls traffic signals for Road A and Road B using a Finite State Machine (FSM). A pedestrian can request permission to cross the road by pressing a pedestrian push button.

The pedestrian button input is synchronized with the system clock, and the request is stored until the controller reaches the pedestrian crossing state.

2. Objectives

- Design a traffic light controller using Verilog HDL.
- Implement a five-state Finite State Machine.
- Generate appropriate traffic light signals for two roads.
- Implement a two-stage pedestrian button synchronizer.
- Detect the rising edge of the pedestrian button.
- Store pedestrian requests using request latching.
- Implement WALK and DON'T WALK signals.
- Verify the design using simulation and waveform analysis.

3. Tools and Technologies

- Hardware Description Language: Verilog HDL
- Simulation Platform: EDA Playground
- Simulator: Icarus Verilog
- Waveform Viewer: EPWave

4. FSM Design

The traffic light controller consists of five states:

State| Road A| Road B| Pedestrian Signal
S0| Green| Red| DON'T WALK
S1| Yellow| Red| DON'T WALK
S2| Red| Green| DON'T WALK
S3| Red| Yellow| DON'T WALK
S4| Red| Red| WALK

State Operation

- S0: Road A receives the GREEN signal while Road B remains RED.
- S1: Road A changes to YELLOW while Road B remains RED.
- S2: Road A remains RED while Road B receives the GREEN signal.
- S3: Road B changes to YELLOW while Road A remains RED.
- S4: Both roads receive RED signals, allowing pedestrians to cross with the WALK signal.

The controller normally follows S0 → S1 → S2 → S3 → S0.

When a pedestrian request is pending, the controller enters S4 after completing S3. After the pedestrian crossing interval, it returns to S0.

5. Pedestrian Button Synchronization

The pedestrian push button is an external asynchronous input.

To synchronize this input with the system clock, two flip-flops are used:

1. First flip-flop captures the external button input.
2. Second flip-flop captures the first flip-flop output.

This reduces the risk of metastability propagating into the controller.

6. Rising Edge Detection

An edge detection circuit detects the transition of the synchronized button signal from LOW to HIGH.

It generates a short pulse whenever a new button press is detected.

This prevents a continuously held button from generating repeated detection pulses.

7. Pedestrian Request Latching

The pedestrian request is stored in a register.

When a button press is detected, the request becomes HIGH and remains HIGH even after the pedestrian releases the button.

The request is cleared when the controller enters the S4 pedestrian crossing state.

8. Timer-Based State Transitions

A counter is used to control the duration of each FSM state.

Each state has a predefined time interval:

- S0: 100 clock cycles
- S1: 20 clock cycles
- S2: 100 clock cycles
- S3: 20 clock cycles
- S4: 50 clock cycles

The testbench overrides these timings with shorter values to make simulation faster.

9. Testbench and Verification

A Verilog testbench was created to verify the functionality of the traffic light controller.

The testbench generates the clock and reset signals and applies different pedestrian button inputs.

Test Scenarios

1. Short pedestrian button press.
2. Holding the pedestrian button for a longer duration.
3. Pressing the button at a different time.
4. Multiple separate pedestrian button presses.
5. Verification of request retention after button release.
6. Verification of pedestrian crossing activation.
7. Verification of traffic-light safety conditions.

10. Safety Verification

The following safety conditions are checked during simulation:

- Both roads must never receive GREEN signals simultaneously.
- Road A must not have multiple traffic lights active simultaneously.
- Road B must not have multiple traffic lights active simultaneously.
- During the WALK phase, both roads must be RED.
- During the WALK phase, DON'T WALK must be LOW.

11. Simulation Results

The design was simulated successfully using EDA Playground with the Icarus Verilog simulator.

Observed simulation results:

- Clock generation completed successfully.
- Reset operation was verified.
- FSM state transitions were observed.
- Pedestrian button synchronization was observed.
- Rising-edge detection was verified.
- Pedestrian request latching was observed.
- Multiple button press scenarios were tested.
- Total detected button press pulses: 5.
- VCD waveform file was generated successfully.
- No safety fatal errors were reported in the simulation log.

12. Project Files

- "traffic_light_week3.v" – Main traffic light controller design.
- "tb_traffic_light_week3.v" – Testbench for simulation and verification.
- "week3_waveform.png" – EPWave waveform screenshot.
- "simulation_output.png" – Simulation output screenshot.

13. Conclusion

The Week 3 traffic light controller with pedestrian crossing functionality was implemented using Verilog HDL.

The design demonstrates a five-state FSM, two-stage button synchronization, rising-edge detection, pedestrian request latching and timer-based state transitions.

The controller provides a pedestrian crossing phase by turning both road signals RED and activating the WALK signal.

The design was simulated and its operation was examined using EDA Playground and EPWave.
