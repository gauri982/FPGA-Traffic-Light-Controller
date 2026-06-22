# 🚦 FPGA-Based Traffic Light Controller (Simulation + Dashboard)

## Overview

This project implements a **Traffic Light Controller using Verilog and Finite State Machine (FSM) design principles**.

The system controls North–South and East–West traffic signals through timed state transitions and demonstrates core VLSI and FPGA concepts.

This project is built and verified **without FPGA hardware** using simulation and a dashboard-based visualization.

---

## Project Objective

Design and simulate a digital traffic light controller that:

* Controls traffic signal sequencing
* Uses FSM-based state transitions
* Demonstrates RTL design using Verilog
* Verifies behavior through simulation
* Visualizes outputs through a dashboard

---

## Features

* Verilog RTL implementation
* FSM-based traffic control
* Testbench verification
* Simulation without hardware
* Interactive dashboard visualization
* Modular project structure
* GitHub-ready documentation

---

## Workflow

Clock Input

↓

State Transition Logic

↓

FSM Controller

↓

Traffic Signal Output

↓

Simulation + Dashboard

---

## State Sequence

S0 → North–South GREEN, East–West RED

↓

S1 → North–South YELLOW, East–West RED

↓

S2 → North–South RED, East–West GREEN

↓

S3 → North–South RED, East–West YELLOW

↓

Repeat

---

## Technologies Used

* Verilog
* Digital Logic
* Finite State Machine (FSM)
* VS Code
* Online Verilog Simulation
* HTML
* CSS
* JavaScript

---

## Project Structure

FPGA-Traffic-Light-Controller/

├── rtl/

├── tb/

├── dashboard/

├── simulation/

├── images/

└── README.md

---

## Simulation Output

Example:

TIME    NS     EW

0       010    000

125     001    000

165     000    010

275     000    001

315     010    000

Interpretation:

010 → GREEN

001 → YELLOW

000 → RED

---

## Dashboard Features

* Live traffic state
* Countdown timer
* Emergency mode
* Pedestrian request
* Traffic event log

---

## How to Run

### Verilog Simulation

1. Open online Verilog simulator
2. Paste RTL and testbench
3. Run simulation
4. Observe state transitions

### Dashboard

1. Open dashboard folder
2. Open index.html
3. Launch using browser or Live Server

---

## Screenshots

Add screenshots inside:

images/

Suggested:

* simulation_output.png
* dashboard_final.png

---

## Future Improvements

* FPGA board deployment
* Adaptive traffic timing
* Sensor integration
* Emergency vehicle detection
* Smart city analytics

---

## Learning Outcomes

Through this project I learned:

* Verilog RTL Design
* FSM Design
* Testbench Creation
* Simulation Workflow
* Digital System Design
* Dashboard Visualization

---

## Author

Student VLSI Project
gauri K

Built for learning and portfolio development.
