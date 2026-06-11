# MRI PC T2\*-IDEAL

*Numerical Simulations, MATLAB code*

> **Simultaneous acquisition of water, fat and velocity images using a Phase-Contrast T2\*-IDEAL method**
> Esteban Denecken, Cristóbal Arrieta, Julio Sotelo, Hernán Mella, and Sergio Uribe

---

## Overview

This repository contains the numerical simulation for the **PC T2*-IDEAL** method, a novel MRI technique that combines Phase-Contrast MRI (2D PC-MRI) and T2\*-IDEAL into a single acquisition, yielding co-registered images of water/fat components and blood flow velocity simultaneously — without additional scan time compared to a standard 2D PC-MRI acquisition.

---

## Method Summary

The method uses a Phase-Contrast Multi-Echo (PCME-MRI) acquisition: two multi-echo gradient echo trains, each preceded by a bipolar gradient of opposite polarity for velocity encoding. The combined echoes are then processed with a modified T2\*-IDEAL algorithm that solves for three chemical species:

- Water with positive velocity encoding
- Water with negative velocity encoding
- Static fat

This formulation estimates fat concentration and two water components simultaneously, from which water-fat separation and velocity images are computed using standard 2D PC-MRI techniques applied to the water-only images. The signal model accounts for a six-peak fat spectral model, B₀ field inhomogeneities, and T2\* decay.

$$S_n = \left(M_W e^{i\left[\phi_W + \phi_V\right]} + M_W e^{i\phi_W} C_{sh}(t_n)\right) e^{-i\gamma \Delta B t_n} e^{-t_n/T_2^*} $$

![PC T2*-IDEAL method](<doc/figures/Fig 1 PC T2-IDEAL method.png>)

---

## Numerical in-silico phantom

*Signal Model*

$$S_n = \left(M_W  e^{i\left[ \phi_{W} + \phi_{V} \right]} + M_F e^{i\phi_{F}} \sum_k \alpha_k e^{i2\pi \Delta f_{k} t_n}\right) e^{-i\gamma \Delta B t_n} e^{-t_n/T_2^*} + N \qquad \sum_k \alpha_k = 1$$

We evaluated the PC T2*-IDEAL in a numerical phantom of 13 vials with water-fat compositions from 0 to 1 fat fraction. We incorporated three vials containing 100\% water and uniform velocities (two at 80 cm/s, while the third one at 40 cm/s).

To further enhance the realism of our phantom, we introduced T2* decay from 10ms in fat fraction 1 to 200 ms in fat fraction 0, we interpolated linearly the T2* for different fat fraction values. We also introduced a gradient field of inhomogeneities from $-$70 to 70 Hz across the entire phantom, from the left upper corner to the right bottom corner.

This numerical phantom considers, a multi-peak model for fat, and customizable additive complex Gaussian noise, all of which contribute to a more realistic simulation environment.

Random Gaussian noise values with zero mean and SD were added to the phantom. We tested the sensitivity to noise by performing 20 different phantom simulations using Gaussian noise with zero mean and different SD ranging from 0\% to 23.5\%.

![Numerical Phantom](<doc/figures/Fig 3 Numerical Phantom.png>)

---

## How to use

To perform a standard numerical simulation, use the primary script:

`PC_T2IDEAL.m`

To perform a numerical simulation with velocity in all vials, use the primary script:

 `PC_T2IDEAL_vel.m `

---

## Requirements

- MATLAB (last tested in R2025a)
- Image Processing Toolbox
- No additional toolboxes are required for core simulations

---

## Paper Citation

```
Denecken, E., Arrieta, C., Sotelo, J., Mella, H. and Uribe, S. (2025), Simultaneous Acquisition of Water, Fat, and Velocity Images Using a Phase-Contrast T2*-IDEAL Method. NMR in Biomedicine, 38: e70049.
https://doi.org/10.1002/nbm.70049
```

---

