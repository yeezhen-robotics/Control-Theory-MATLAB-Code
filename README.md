# Tracking and Regulation of an Inverted Pendulum on a Cart

![MATLAB](https://img.shields.io/badge/MATLAB-R2026b%2B-orange?logo=mathworks)
![Toolbox](https://img.shields.io/badge/Control_System_Toolbox-required-blue)
![Course](https://img.shields.io/badge/ELEC60008%2F70089-Control_Engineering-lightgrey)
 
MATLAB code for the *Tracking and Regulation* coursework (Control Engineering, Imperial College London, 2026/27).
 
The cart position $s(t)$ is made to track a sinusoidal reference $d_2(t) = \alpha \sin \omega t$ while a square-wave force disturbance $d_1(t)$ acting on the cart is rejected. The controller is a **full information regulator** $u = Kx + Ld$, designed on the linearised plant. It is tested on both the linear and the nonlinear cart–pendulum model.
 
---
 
## Repository structure (Codebase only)
 
| File | Purpose |
|---|---|
| `simulations.m` | Main script: linearisation checks, controller design, all simulations and figures (parts A4–B4) |
| `cartpolemodel.m` | Nonlinear cart–pendulum dynamics, used by `ode45` |
| `README.md` | This file |
 
---
 
## Requirements
 
- **MATLAB R2026b or later** (the plotting code uses `Name=Value` syntax)
- (The code here was only ran on MATLAB 2026b, so I am unaware if there will be any backporting issues although I had to change a lot of handles when porting some code over from 2025b, so expect minor differences in functionality or unexpected behaviour.)
- **Control System Toolbox** for `ctrb`, `obsv` and `place`
 
---
 
## How to run
 
1. Put `simulations.m` and `cartpolemodel.m` in the same folder.
2. Open `simulations.m` in MATLAB.
3. Run the whole script, or run it section by section with **Run Section** (`Ctrl+Enter`). Sections build on each other, so run them in order.
 
> **Runtime:** the frequency sweep (B4) steps the linear plant with forward Euler at `DT = 1e-4` for three frequencies. Expect roughly a minute for the full script.
 
---

## AI Disclosure
This Readme.md file was partially AI Generated (Claude Sonnet 5.5) to explain the repository for my own book-keeping and future reference.

---

## Reference
 
G. Scarciotti, *Notes on Tracking and Regulation*, Control Engineering, Imperial College London, 2026 (based on a document by A. Astolfi).
