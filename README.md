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
 
## Script sections
 
| Section | Coursework part | What it does |
|---|---|---|
| **A4–A7 checks** | A4, A6, A7 | Controllability rank test, closed-loop pole placement, observability of the extended plant–exosystem system |
| **B1** | B1 | Designs $K$ (Ackermann, poles at $-3, -4, -5, -6$), solves the FBI equations for $\Pi$ and $\Gamma$, and computes $L = \Gamma - K\Pi$ |
| **B2 Plots** | B2 | Simulates the linear closed loop (forward Euler) and plots $u(t)$, $y(t)$, $e(t)$ and $\phi(t)$ |
| **B3** | B3 | Applies the same control law to the nonlinear model with `ode45` |
| **B4 Super Sweep** | B4 | Repeats the design and simulation for $\omega \in \{0.1, 1, 10\}$ on both plants and compares them side by side |
 
---
 
## Key parameters
 
| Symbol | Variable | Value |
|---|---|---|
| $g$ | `g` | 9.81 m/s² |
| $M,\ L,\ F$ | — | 1 (built into $A$, $B$, $P$) |
| $d_1$ amplitude | `alpha_square` | 0.5 N |
| $d_1$ period | `T` | 50 s |
| $d_2$ amplitude | `alpha` | 1 |
| $d_2$ frequency | `w` / `w_list` | 0.1 (B1–B3); 0.1, 1, 10 (B4) |
| Closed-loop poles | — | $-3, -4, -5, -6$ |
 
---
 
## Implementation notes
 
- **Sign convention.** The Notes use $u = Kx$ with closed loop $A + BK$, so Ackermann's formula carries a minus sign. MATLAB's `place` uses $A - BK$ and therefore returns $-K$.
- **Pendulum-fall guard.** At $\omega = 10$ the nonlinear pendulum cannot follow the reference. The local function `phiFall` stops `ode45` once $|\phi| \ge \pi/2$, so the solver doesn't stall. As a MATLAB local function, it must stay at the **end** of `simulations.m`.
- **LaTeX rendering.** The script sets the default interpreter to LaTeX at the top. Run that section first, or figure labels show raw `$...$`.
 
---

## AI Disclosure
This Readme.md file was partially AI Generated (Claude Sonnet 5.5) to explain the repository for my own book-keeping and future reference.

## Reference
 
G. Scarciotti, *Notes on Tracking and Regulation*, Control Engineering, Imperial College London, 2026 (based on a document by A. Astolfi).
