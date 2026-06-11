# MRI Water-Fat Separation T2*-IDEAL

$f_x$ `T2IDEAL(Sn,tn)`: Function that performs T2*-IDEAL Water-Fat separation in an MRI acquisition.

*Input:*
- `Sn`: Signal acquisition
- `tn`: Echo times $[s]$

*Output:*
- `Mw` and `Mf`: Water and Fat images respectively
- `Phi`: Estimated Field Map $[Hz]$
- `T2`: Estimated T2* map

The T2*-IDEAL water-fat separation method proposed by Yu et al. 2007 considers a signal model with two chemical species (water and fat). This method removes field map inhomogeneities of the main field $B_0$ and interference of water-fat separation with iron-induced T2* effects.

## Signal Model

T2*-IDEAL assumes that the measured MR signal $S_n$, at the echo time (TE) $t_n$, is the sum of water and fat components, represented by $\rho_W$ and $\rho_F$. The fat concentration is multiplied by a chemical shift factor $C_{sh}$ which is expressed as a weighted sum of exponentials. This factor accounts for a multi-peak fat model, incorporating six spectral peaks with corresponding weighting coefficients $\alpha_k$. The MR signal is affected by inhomogeneities of the main field $B_0$ and T2* decay. In the signal model the inhomogeneities are represented by $\Delta B$.

$$S_n = \left(\rho_W + \rho_F C_{sh}(t_n)\right) e^{-i\gamma \Delta B t_n} e^{-t_n/T_2^*}$$

$$C_{sh}(t_n) = \sum_k \alpha_k e^{i2\pi \Delta f_{k} t_n} \quad \text{where} \quad \sum_k \alpha_k = 1$$

This signal model considers water and fat components as complex values composed of magnitude ($M_W$ and $M_F$) and phase ($\phi_W$ and $\phi_F$). Therefore, we can represent $\rho_W=M_W e^{i\phi_W}$ and $\rho_F=M_F e^{i\phi_F}$.


## T2*-IDEAL method

We considered a phase-compensated multi-echo acquisition with six echo times (TEs) for water-fat separation ($n = 1,\:2,\:...,\:6$).

$$S_n = \left(\rho_W + \rho_F C_{sh}(t_n)\right) e^{-i2\pi\psi t_n} \quad \text{where} \quad \psi = \frac{\gamma\Delta B}{2\pi} + i\frac{1}{2\pi T_2^*}$$

Considering all echoes in this equation can be formulated in a matrix form:

$${\bf S} = {\bf P}(\psi)\cdot {\bf A} \rho$$

Where:

$${\bf S} = \left[\begin{matrix}
S(t_1) \\
S(t_2) \\
S(t_3) \\
S(t_4) \\
S(t_5) \\
S(t_6)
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
1 & C_{sh}(t_1) \\
1 & C_{sh}(t_2) \\
1 & C_{sh}(t_3) \\
1 & C_{sh}(t_4) \\
1 & C_{sh}(t_5) \\
1 & C_{sh}(t_6)
\end{matrix}\right]
\quad
\rho = \left[\begin{matrix}
\rho_{W} \\
\rho_{F}
\end{matrix}\right]$$

This equation system is solved for each pixel.


1. We considered an initial estimation of field map $\hat{\psi}$ to estimate the signal from each chemical species

$$\hat{\rho} = ({\bf A}^T {\bf A})^{-1} {\bf A}^T \left[{\bf P}(-\hat{\psi})\cdot {\bf S} \right]$$

The estimation of the field map $\hat{\psi}$ is reﬁned by defining error terms

$$S(t_n) \approx \left(\rho_W + \Delta\rho_W + \left(\rho_F + \Delta\rho_F \right) C_S(t_n)\right) e^{i2\pi \psi t_n} e^{i2\pi \Delta\psi t_n}
\qquad
C_S(t_n) = \sum_k \alpha_k e^{i2\pi \Delta f_{k} t_n}$$

Using the Taylor approximation: $e^{i2\pi \Delta \psi t_n} \approx 1 + i2\pi \Delta \psi t_n$

$$S(t_n) \approx \left(\rho_W + \Delta\rho_W + \left(\rho_F + \Delta\rho_F \right) C_S(t_n)\right) e^{i2\pi \psi t_n} \left(1 + i2\pi \Delta \psi t_n\right)$$

$$S(t_n) \approx \left(\rho_W + \Delta\rho_W + \left(\rho_F + \Delta\rho_F \right) C_S(t_n)\right) e^{i2\pi \psi t_n} + i2\pi \Delta \psi t_n \left(\rho_W + \Delta\rho_W + \left(\rho_F + \Delta\rho_F \right) C_S(t_n)\right) e^{i2\pi \psi t_n}$$

We considered: $\Delta \psi \Delta \rho_W \approx 0$ and $\Delta \psi \Delta \rho_F \approx 0$, therefore:

$$S(t_n) \approx \left(\rho_W + \Delta\rho_W + \left(\rho_F + \Delta\rho_F \right) C_S(t_n)\right) e^{i2\pi \psi t_n} + i2\pi \Delta \psi t_n \left(\rho_W + \rho_F C_S(t_n)\right) e^{i2\pi \psi t_n}$$

Therefore, we obtain the equation system:

$${\bf S} = {\bf P}(\hat{\psi})\cdot {\bf A} \hat{\rho} + {\bf P}(\hat{\psi})\cdot {\bf B} (\hat{\rho})\cdot {\bf y}$$

Where:

$$B = [\bf{g} | A] =  \left[\begin{matrix}
\left(\rho_{W_0} + \rho_F C_{sh}(t_1)\right) i2\pi t_1 & 1 & C_{sh}(t_1) \\
\left(\rho_{W_0} + \rho_F C_{sh}(t_2)\right) i2\pi t_2 & 1 & C_{sh}(t_2) \\
\left(\rho_{W_0} + \rho_F C_{sh}(t_3)\right) i2\pi t_3 & 1 & C_{sh}(t_3) \\
\left(\rho_{W_V} + \rho_F C_{sh}(t_4)\right) i2\pi t_4 & 1 & C_{sh}(t_4) \\
\left(\rho_{W_V} + \rho_F C_{sh}(t_5)\right) i2\pi t_5 & 1 & C_{sh}(t_5) \\
\left(\rho_{W_V} + \rho_F C_{sh}(t_6)\right) i2\pi t_6 & 1 & C_{sh}(t_6)
\end{matrix}\right]
\qquad
{\bf y} = \left[\begin{matrix}
\Delta \psi \\
\Delta \rho_{W} \\
\Delta \rho_F
\end{matrix}\right]$$

We define:

$$g_n = \left(\rho_{W} + \rho_F C_{sh}(t_n)\right) i2\pi t_n$$


2. Calculate the error of the ﬁeld map, $\Delta\psi$ using:

$${\bf y} = ({\bf B}^T {\bf B})^{-1} {\bf B}^T \left[{\bf P}(-\hat{\psi})\cdot {\bf S} - {\bf A}\hat{\rho}\right]$$


3. Recalculate

$$\hat{\psi} = \hat{\psi} + \Delta\psi$$


4. Recalculate the signal ${\bf S}$ using the new estimation of $\hat{\psi}$

$${\bf S} = {\bf P}(\hat{\psi})\cdot {\bf A} \rho$$


5. Repeat the steps (2) to (4) until the error $\Delta\psi$ is small (e.g., < 1 Hz).


6. Recalculate the final estimate of each chemical species image with:

$${\rho} = ({\bf A}^T {\bf A})^{-1} {\bf A}^T \left[{\bf P}(-\hat{\psi})\cdot {\bf S} \right]$$
