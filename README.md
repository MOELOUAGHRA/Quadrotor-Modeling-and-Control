# Quadrotor modeling and control

**Undergraduate final project · FSDM, Fez · May 2025**

My first altitude controller overshot the requested height by **44.62%** in simulation. After PID tuning, the peak overshoot fell to **4.21%** and the rise time dropped from 0.4992 s to 0.0792 s.

![Altitude step responses before and after tuning, Figure IV-7](images/pid.webp)

## From position error to rotor speed

I used a six-degree-of-freedom Newton–Euler model. The horizontal loops request accelerations. The tilt conversion uses yaw to convert those requests into roll and pitch references. The attitude controller and altitude loop then supply the mixer.

![Original closed-loop Simulink diagram](images/model.webp)

For an upward-positive vertical axis, the model uses

$$\ddot z = \frac{U_1}{m}\cos\phi\cos\theta - g - \frac{k_{ftz}}{m}\dot z$$

At level hover, a mass of 0.486 kg requires a total thrust of 4.76766 N. This gives a simple way to check the signs before tuning any gains.

| Block from the thesis | What to inspect |
|---|---|
| [Rigid-body dynamics](matlab/les_dynamiques.m) | Translational drag, cross-axis terms and rotor inertia |
| [Horizontal acceleration to tilt](matlab/convertion_xy_phi_tht.m) | The effect of yaw on the roll and pitch requests |
| [Motor allocation](matlab/algorithme_mixage_moteur.m) | Squared speeds, nonnegative clipping and signed rotor speed sum |

## Following a helix

![Reference and simulated helical trajectory](images/trajectory.webp)

A 3D plot can hide a phase difference. The [three component plots](images/helix-axes.png) show the reference and response against time. The [step responses](images/position.png) are a separate experiment.

| Axis | Rise time (s) | Overshoot |
|---|---:|---:|
| x | 0.6474 | 0% |
| y | 0.6839 | 0% |
| z | 0.0792 | 4.21% |
| Yaw | 0.0635 | 0.49% |

[PID gains](results/pid.csv) · [Step response data](results/steps.csv) · Tables IV-2, IV-3 and IV-5 in *Modélisation et commande d’un véhicule aérien autonome*.

## Working with the MATLAB files

From the repository root in MATLAB, run

```matlab
cd matlab
check_hover
```

The three block functions are transcriptions of the report appendices with formatting cleaned up. The checks and [trajectory replay](matlab/replay.m) are additions. With a timestamp vector and two N-by-3 arrays in metres, use `replay(t, reference, actual)` to animate a log.

The original Simulink file and raw flight-path arrays are unavailable. The figures show simulation results from the thesis. The mixer uses the report's normalized moment convention and clips negative squared speeds. The angular drag terms retain the squared rates printed in Appendix 1, so their sign deserves review for negative rates. These equations have not been validated on an aircraft.

---

[Mohammed El Ouaghra](https://github.com/MOELOUAGHRA) · [Project page](https://moelouaghra.vercel.app/projects/quadrotor/)
