# Flyback CCM Converter: Modeling and Dual-Loop Control

Complete design, modeling, control, and simulation of an isolated step-up Flyback converter operating in continuous conduction mode (CCM).

> **Copyright © 2026 Aviel Parshan. All Rights Reserved.**  
> This repository is shared for portfolio and evaluation purposes only. It is not open-source software. See [COPYRIGHT.md](COPYRIGHT.md).

![Closed-loop Flyback converter and controller](docs/assets/closed-loop-schematic.png)

## Project overview

The project develops a Flyback DC-DC converter from the power-stage design through closed-loop verification. It includes:

- Open-loop converter design and PSIM verification.
- Averaged and small-signal models.
- Average current-mode control (ACM).
- An inner current loop and an outer voltage loop.
- MATLAB stability analysis over the full operating range.
- Closed-loop PSIM verification under simultaneous input-voltage and load variations.

The full derivation and discussion are available in the [final report](docs/Flyback_CCM_Final_Report.pdf) (Hebrew).

## Design specifications

| Parameter | Value |
|---|---:|
| Converter topology | Isolated Flyback |
| Operating mode | CCM |
| Input voltage | 72-80 V DC |
| Regulated output voltage | 480 V DC |
| Output power | 120-150 W |
| Switching frequency | 100 kHz |
| Transformer turns ratio ($N_1:N_2$) | 1:10 |
| Magnetizing inductance | 553.84 µH |
| Output capacitance | 260.41 nF |
| Control method | Average current-mode control |

## Control architecture

The controller uses two nested feedback loops:

1. **Inner current loop** - regulates the magnetizing current and provides a fast response to power-stage disturbances.
2. **Outer voltage loop** - regulates the 480 V output and generates the current-loop reference.

The MATLAB scripts evaluate the nominal models and sweep the complete operating range:

- $V_{in} = 72, 76, 80\text{ V}$
- $P_o = 120, 130, 140, 150\text{ W}$

Gain margin and phase margin are displayed using MATLAB's `margin(...)` function.

## Stability analysis

### Current-loop sweep

The compensated current loop remains stable throughout the evaluated operating range. The displayed full-range response reports a phase margin of approximately 63.8°.

![Current-loop Bode sweep](docs/assets/current-loop-bode-sweep.png)

### Voltage-loop sweep

The outer voltage loop is designed with a lower crossover frequency than the current loop. The displayed full-range response reports a phase margin of approximately 76.4° at 1.04 kHz.

![Voltage-loop Bode sweep](docs/assets/voltage-loop-bode-sweep.png)

## Closed-loop simulation

The PSIM closed-loop model sweeps the input voltage from 72 V to 80 V while the output-power reference changes from 120 W to 150 W.

The report records:

- Output-voltage range of approximately 470.5-483 V during the sweep.
- A reported peak-to-peak output-voltage span of 2.6% relative to 480 V.
- Continuous magnetizing current throughout the tested operating range.
- A reported magnetizing-current ripple of approximately 4.23% at 150 W.

![Closed-loop simulation results](docs/assets/closed-loop-results.png)

## Repository structure

```text
.
├── README.md
├── COPYRIGHT.md
├── CITATION.cff
├── docs/
│   ├── Flyback_CCM_Final_Report.pdf
│   └── assets/
├── matlab/
│   ├── current_loop/pFlyback_CC.m
│   └── voltage_loop/pFlyback_CV.m
└── simulations/
    └── psim/
        ├── open_loop/
        └── closed_loop/
```

## Running the files

### MATLAB

Requirements:

- MATLAB
- Control System Toolbox

Run the scripts separately because each script begins by clearing the workspace:

```matlab
run('matlab/current_loop/pFlyback_CC.m')
run('matlab/voltage_loop/pFlyback_CV.m')
```

### PSIM

The schematics were created with **PSIM 2025.1**. Open one of the following files in a compatible PSIM installation:

- `simulations/psim/open_loop/Flyback_OL.psimsch`
- `simulations/psim/closed_loop/Flyback_CL.psimsch`

The accompanying `.smv` files contain saved Simview results.

## Scope and limitations

The project is based on analytical models and simulation. A hardware implementation would also require semiconductor selection, transformer construction, isolation and creepage design, gate driving, sensing, protection, thermal design, and validation of parasitic effects.

<div dir="rtl" align="right">

## תקציר בעברית

בפרויקט בוצע תכנון מלא של ממיר Flyback מבודד הפועל במצב CCM ומעלה מתח כניסה של 72-80 וולט למתח מוצא מבוקר של 480 וולט, בהספק של 120-150 ואט. העבודה כוללת תכנון בחוג פתוח, מודל ממוצע, מודל אות קטן, בקרת זרם ממוצעת עם חוג זרם פנימי וחוג מתח חיצוני, ניתוח יציבות ב-MATLAB ואימות בחוג סגור ב-PSIM.

</div>

## Author

**Aviel Parshan**  
Electrical Engineering

For permission requests, contact the author through the GitHub profile associated with this repository.
