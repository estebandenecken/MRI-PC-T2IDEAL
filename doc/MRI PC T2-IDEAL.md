# MRI PC T2*-IDEAL

$f_x$ `T2IDEAL3C(S1,S2,tn1,tn2)`: Function that performs T2*-IDEAL Water-Fat separation in an MRI acquisition considering three chemical elements to perform PC with water components.

*Input:*
- `S1` and `S2`: Signal acquisitions
- `tn1` and `tn2`: Echo times $[s]$ corresponding to each acquisition

*Output:*
- `Mw1` and `Mw2`: Water components estimated
- `Mf`: Fat component estimated
- `Phi`: Estimated Field Map $[Hz]$
- `T2`: Estimated T2* map

To model the combined effect of velocity and water-fat encoding, we assumed that only water components had velocity and were encoded in the signal phase and characterized by ${\vec{m}}_n\cdot{\vec{v}}_0$ in the signal model. Fat components were assumed static. 

$$S_n = \left(\rho_W e^{i \vec{m}_n \cdot \vec{v}_0} + \rho_F C_{sh}(t_n)\right) e^{-i\gamma \Delta B t_n} e^{-t_n/T_2^*} $$

Since in phase-contrast we considered velocity measurements only in one direction: ${\vec{m}}_n\cdot{\vec{v}}_0 = \phi_V$, therefore

$$S_n = \left(\rho_W e^{i\phi_V} + \rho_F C_{sh}(t_n)\right) e^{-i2\pi\psi t_n} \quad \text{where} \quad \psi = \frac{\gamma\Delta B}{2\pi} + i\frac{1}{2\pi T_2^*}$$

PC T2*-IDEAL requires acquiring a gradient echo multi-echo sequence of two echo trains preceded by two bipolar gradients of opposite polarity. Then, we assemble all the echoes and apply the T2*-IDEAL algorithm for three chemical species: two different water species with positive and negative polarity for velocity encoding and static fat species. The model assumes a unique $\Delta B$ and T2*. In the second acquisition the TEs are displaced by a temporal shift to obtain six different TEs for water-fat separation.

Alternatively, PC T2*-IDEAL can be implemented by performing two acquisitions, one with bipolar pulses and one without bipolar pulses.

Acquisition 1 PC IDEAL: $S_{-}$ or $S_0$: $TE_1 \qquad TE_2 \qquad TE_3$

Acquisition 2 PC IDEAL: $S_{+}$ or $S_V$: $\qquad TE_4 \qquad TE_5 \qquad TE_6$

We modeled the least-squares optimization problem with two water components. The first three echoes preceding by a bipolar gradient of negative polarity contribute to the first water component $\rho_{W-}$ and the fat component $\rho_{F}$. The second three-echo train contributes to the second water component $\rho_{W+}$ and to $\rho_{F}$. The following equation shows the least-squares problem that solves PC T2*-IDEAL.

$${\bf S} = {\bf P}(\psi)\cdot {\bf A} \rho$$

Where:

$${\bf S} = \left[\begin{matrix}
S_-(t_1) \\
S_-(t_2) \\
S_-(t_3) \\
S_+(t_4) \\
S_+(t_5) \\
S_+(t_6)
\end{matrix}\right] 
\quad
P(\psi) = \left[\begin{matrix}
e^{-i2\pi\psi t_1} & 0 & 0 & 0 & 0 & 0 \\
0 & e^{-i2\pi\psi t_2} & 0 & 0 & 0 & 0 \\
0 & 0 & e^{-i2\pi\psi t_3} & 0 & 0 & 0 \\
0 & 0 & 0 & e^{-i2\pi\psi t_4} & 0 & 0 \\
0 & 0 & 0 & 0 & e^{-i2\pi\psi t_5} & 0 \\
0 & 0 & 0 & 0 & 0 & e^{-i2\pi\psi t_6} \\
\end{matrix}\right]$$

$$A =  \left[\begin{matrix}
1 & 0 & C_{sh}(t_1) \\
1 & 0 & C_{sh}(t_2) \\
1 & 0 & C_{sh}(t_3) \\
0 & 1 & C_{sh}(t_4) \\
0 & 1 & C_{sh}(t_5) \\
0 & 1 & C_{sh}(t_6)
\end{matrix}\right]
\quad
\rho = \left[\begin{matrix}
\rho_{W_0} \\
\rho_{W_V} \\
\rho_{F}
\end{matrix}\right]$$

This system is solved for each pixel using T2*-IDEAL considering three chemical species.

$${\rho} = ({\bf A}^T {\bf A})^{-1} {\bf A}^T \left[{\bf P}(-\hat{\psi})\cdot {\bf S} \right]$$

$$\rho = \left[\begin{matrix}
\rho_{W_0} \\
\rho_{W_V} \\
\rho_{F}
\end{matrix}\right] = \left[\begin{matrix}
M_W e^{\phi_{W0}} \\
M_W e^{\phi_{W0} - \phi_V} \\
M_{F} e^{\phi_{F0}}
\end{matrix}\right] $$

Once the chemical species have been estimated, the velocity is estimated by calculating phase-contrast with the two water components.

$$\angle\left(\rho_{W_0} \cdot \rho_{W_V}^*\right) = \phi_V$$

$$V = VENC \cdot \frac{\phi_V}{\pi}$$

Finally, water and fat images are computed using the magnitude of the species obtained.

$$M_W = \frac{|\rho_{W_0}| + |\rho_{W_V}|}{2} \qquad
M_F = |\rho_{F}|$$
