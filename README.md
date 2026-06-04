# MinSeg LQR Balancing Robot Simulation

## Project Overview

This project presents the modeling and control design of a MinSeg inverted pendulum balancing robot using MATLAB and Simulink.

The objective was to build a state-space model of the balancing robot and design a Linear Quadratic Regulator (LQR) controller to stabilize the unstable inverted pendulum system.

The project includes parameter definition, state-space model construction, controllability-based control design, LQR gain calculation, closed-loop eigenvalue analysis, and Simulink implementation.

---
## Project Preview

### MinSeg Balancing Robot
<img src="media/minseg_robot.png" width="700">

### State-Space Model
<img src="media/state_space_model.png" width="800">

### LQR Controller Scheme
<img src="media/lqr_controller_scheme.png" width="800">

### Simulink Implementation
<img src="media/simulink_model.png" width="900">

### Closed-Loop Response
<img src="media/closed_loop_response.png" width="800">

---

## System Description

The MinSeg robot is a two-wheeled inverted pendulum system. Like many balancing robots, it is naturally unstable and requires active feedback control to remain upright.

The system is modeled using four states:

* Pendulum angle
* Pendulum angular velocity
* Wheel position
* Wheel velocity

The control input is the motor voltage.

---

## Control Method

A Linear Quadratic Regulator (LQR) controller was used to stabilize the system.

The controller minimizes a quadratic cost function that balances:

* State tracking performance
* Control effort
* Stability of the closed-loop system

The MATLAB script calculates the state-space matrices and computes the LQR gain matrix using:

```matlab
K = lqr(A, B, Q, R)
```

---

## Main Features

* MinSeg inverted pendulum modeling
* MATLAB state-space formulation
* LQR controller design
* Closed-loop eigenvalue analysis
* Simulink implementation
* Parameter-based model construction
* Balancing robot control simulation

---

## Repository Structure

```text
.
├── simulation/
│   ├── LQR_final.slx
│   └── LQRparams_final.m
│
├── docs/
│   └── minseg_project_reference.pdf
│
├── media/
│
├── requirements.txt
└── README.md
```

---

## MATLAB / Simulink Files

### `LQRparams_final.m`

This script defines the physical parameters of the MinSeg robot, constructs the state-space model, and computes the LQR controller gain.

It includes:

* Robot physical parameters
* Mass matrix construction
* State-space matrices `A`, `B`, `C`, and `D`
* LQR weighting matrices `Q` and `R`
* LQR gain calculation
* Closed-loop eigenvalue analysis

### `LQR_final.slx`

This Simulink model implements the LQR-controlled balancing robot system and simulates the closed-loop response.

---

## Technologies Used

* MATLAB
* Simulink
* Control System Toolbox
* State-Space Modeling
* LQR Control

---

## Skills Demonstrated

* Control Systems
* State-Space Modeling
* Linear Quadratic Regulator Design
* Dynamic System Simulation
* MATLAB Programming
* Simulink Modeling
* Stability Analysis
* Balancing Robot Control

---

## Notes

The included PDF is used as a project reference document showing the modeling and control concepts behind the MinSeg inverted pendulum robot. The main implementation files are the MATLAB script and Simulink model in the `simulation` folder.

---

## Author

**Pooya Zare Baravati**

Master's Student in Autonomous Vehicle Engineering
University of Naples Federico II
