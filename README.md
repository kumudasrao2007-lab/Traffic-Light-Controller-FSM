# Traffic-Light-Controller-FSM
## Project Description

The Two-Road Traffic Light Controller is an FSM-based digital design developed to control traffic signals at a two-road junction.

The system controls the traffic lights of Road A and Road B in a predefined sequence to ensure systematic traffic movement.

The controller consists of four states (S0, S1, S2 and S3). Each state represents a specific combination of RED, YELLOW and GREEN signals for both roads.

A timer controls the duration of each state. When the timer expires, the controller transitions to the next state.

The project uses a Moore Finite State Machine (FSM), in which the outputs depend only on the present state.
## FSM Type Selection

**Selected FSM: Moore Machine**

A Moore Finite State Machine is selected for this Traffic Light Controller.

In a Moore machine, the outputs depend only on the present state and not directly on the input signals.

Each state produces a fixed traffic-light combination for Road A and Road B. The timer completion signal controls the transition from one state to the next.

**Reason for Selection:**

The Moore machine is selected because it provides predictable outputs, a simple state-based design and easier implementation for the traffic light controller.
## State Definitions

The traffic light controller consists of four states:

| State | Road A | Road B |
|---|---|---|
| S0 | GREEN | RED |
| S1 | YELLOW | RED |
| S2 | RED | GREEN |
| S3 | RED | YELLOW |

- S0: Road A is GREEN and Road B is RED.
- S1: Road A is YELLOW and Road B is RED.
- S2: Road A is RED and Road B is GREEN.
- S3: Road A is RED and Road B is YELLOW.

## State Transition Description

The controller follows the sequence S0 → S1 → S2 → S3 → S0. It stays in the current state when "Timer_done = 0" and moves to the next state when "Timer_done = 1". Reset returns the controller to S0.

## Clock Cycle Selection

The green light states (S0 and S2) are set to 100 clock cycles, while the yellow light states (S1 and S3) are set to 20 clock cycles.
## State Diagram
![State Diagram](state_diagram.png)

## State Table
![State Table](state_table.png)

## Timing Table
![Timing Table](timing_table.png)
