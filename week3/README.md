Week 3 – Traffic Light Controller with Pedestrian Synchronisation

Project Overview

In Week 3, we implemented a traffic light controller using Verilog HDL with pedestrian button synchronisation and request latching.

The system controls traffic flow between two roads using a Finite State Machine (FSM) and provides a dedicated pedestrian crossing phase when a pedestrian request is detected.

FSM Design

The controller consists of five states:

- S0: Road A Green, Road B Red.
- S1: Road A Yellow, Road B Red.
- S2: Road A Red, Road B Green.
- S3: Road A Red, Road B Yellow.
- S4: Both roads Red, Pedestrian Walk enabled.

State transitions are controlled using clock cycles and timing counters.

Pedestrian Button Synchronisation

A two-flip-flop synchronisation mechanism is used to synchronise the pedestrian button input.

- "ff1" captures the button input.
- "ff2" captures the output of "ff1".
- "previous" stores the previous value of "ff2".
- Rising-edge detection detects a new button press.

Pedestrian Request Latching

A request latch stores the pedestrian request even after the button is released.

The FSM checks the stored request at designated state transitions. When a request is accepted, the controller enters S4, where both vehicle directions are stopped and the pedestrian WALK signal is activated.

The request is cleared after the pedestrian phase.

Simulation and Verification

The design was simulated using a Verilog testbench in EDA Playground. The simulation waveform was used to observe the traffic light states, button synchronisation, rising-edge detection, request latching and pedestrian crossing operation.

Conclusion

Week 3 demonstrates a traffic light controller with pedestrian button synchronisation, rising-edge detection and request latching. The FSM includes a dedicated pedestrian crossing state to stop vehicle traffic while pedestrians cross.
