# Simultaneous acquisition of water, fat and velocity images using a Phase-contrast T2*-IDEAL method

*Esteban Denecken* $^{1,2}$, *Cristóbal Arrieta* $^{3}$, *Julio Sotelo* $^{4}$, *Hernán Mella* $^{5}$ *and Sergio Uribe* $^{1,6}$

1. Biomedical Imaging Center, Pontificia Universidad Católica de Chile, Santiago, Chile.
2. Department of Electrical Engineering, Pontificia Universidad Católica de Chile, Santiago, Chile.
3. Faculty of Engineering, Universidad Alberto Hurtado, Santiago, Chile.
4. Departamento de Informática, Universidad Técnica Federico Santa María, Santiago , Chile.
5. School of Electrical Engineering, Pontificia Universidad Católica de Valparaíso, Valparaíso, Chile.
6. Department of Medical Imaging and Radiation Sciences, School of Primary and Allied Health Care / Faculty of Medicine, Nursing and Health Sciences. Monash University, Melbourne, Australia.


## Abstract

Water-fat separation MRI techniques use frequency differences between water and fat encoded in the phase of the MR signal. Similarly, phase-contrast MRI (2D PC-MRI) uses phase differences to estimate blood flow velocity. This study proposes to enhance efficiency by acquiring both images in a single scan, resulting in co-registered images of water-fat species and velocity.

This work introduces a method that combines phase-contrast with T2*-IDEAL to acquire water-fat components and velocity images in a single MR acquisition. We developed a Phase-Contrast Multi-Echo (PCME-MRI) acquisition to obtain IDEAL MR images with velocity encoding. Our T2*-IDEAL method estimates velocity and separates water-fat components by considering three chemical species: fat concentration and two water components with velocity information.

The proposed PC T2*-IDEAL method was validated with a numerical phantom and 2D MR axial images of the neck in 14 healthy volunteers, measuring blood flow in the carotid arteries and water-fat components around the region of interest. In volunteers, the median and range MAE when comparing PC T2*-IDEAL and standard T2*-IDEAL fat fraction was 0.06 $\pm$ 0.02. The median and range of velocity for PC T2*-IDEAL were 8.44 and [6.23, 10.6] ml, compared to 7.16 and [4.79, 8.78] ml obtained by 2D PC-MRI.

Numerical phantom simulations demonstrated similar results in water-fat components and velocity information compared to standard T2*-IDEAL and 2D PC-MRI methods. Volunteer images showed accurate estimations of water-fat components and differences in velocity information using PC T2*-IDEAL in comparison with standard 2D PC-MRI.


## Introduction

Water-fat separation MRI techniques that use iterative least-squares estimation methods offer flexibility, compared to traditional Dixon methods [1-3], allowing the use of variable Echo Times (TE) increments to optimize signal-to-noise ratio (SNR) or improve speed [4-6]. Along with measuring water-fat components, it would be beneficial to simultaneously measure velocity information in the same acquisition [7, 8].

Phase-contrast MRI (2D PC-MRI) is a non-invasive technique that can provide quantitative flow and anatomic information [9, 10], detect abnormal flow dynamics [10, 11], and compute relevant hemodynamic parameters [12-15]. To do so, 2D PC-MRI requires acquisitions with bipolar gradients. These gradients induce a velocity-dependent MR phase on the tissue magnetization [9].

Capturing both water-fat components and velocity images concurrently implies a significant technical challenge. Johnson et al. [16] proposed a chemical shift and radial dual-echo sequence to simultaneously obtain water-fat and velocity imaging. This technique recovered velocity images of blood corrected by the influence of fat. The results are promising; however, they require a non-linear reconstruction algorithm. To our knowledge, no other publications have attempted to simultaneously assess water-fat and flow velocity. We recently presented a work where Dixon and 2D PC-MRI were combined to obtain water-fat and flow velocity [17]. Combining Dixon and 2D PC-MRI has several limitations, including the difficulties in incorporating a multipeak model of the fat and T2* decay, as well as the inflexibility in choosing the echo times.

In this work, we introduced a method that combines 2D PC-MRI and a T2*-IDEAL technique to obtain water-fat components and velocity images in a single MR acquisition. Some preliminary results of this work were also presented recently [18]. We used a phase-contrast multi-echo pulse sequence (PCME-MRI) that combines two different IDEAL acquisitions with bipolar gradients of opposed polarity before the readouts to encode blood flow velocity. Our PC T2*-IDEAL method computes the fat concentration and two water components to compute the 2D PC-MRI.

The proposed method uses a single acquisition for water-fat separation and velocity estimation. Our study focused on voxels containing both moving water and static fat. This approach enhances the efficiency of obtaining both types of images simultaneously. Moreover, it reduces echo spacing between acquired TEs, allowing more flexibility in the determination of echo times. This method could have potential applications in cardiovascular [19, 20] and fatty liver diseases [21, 22] such as Metabolic Dysfunction Associated Steatotic Liver Disease (MASLD) [21, 22], diabetes [23], and cardiac steatosis [19, 20]. However, those applications are out of the scope of this manuscript, here we present a proof-of-concept study applied to the carotid artery of healthy volunteers.


## Methods

### Signal Model

The measured signal $S_n$, at the echo time (TE) $t_n$, is the sum of water and fat components, represented by $\rho_W$ and $\rho_F$ respectively in Eq. (1). To model the combined effect of velocity and water-fat encoding, we assumed that only water components had velocity and were encoded in the signal phase and characterized by $\phi_V$ in Eq. (1). Fat components were assumed static. The fat concentration is multiplied by a chemical shift factor $C_{sh}$ (Eq. (1b)) which is expressed as a weighted sum of exponentials. This factor accounts for a multi-peak fat model, incorporating six spectral peaks with corresponding weighting coefficients $\alpha_k$ [24-26]. The MR signal is affected by inhomogeneities of the main field $B_0$ and T2* decay. In Eq. (1), the inhomogeneities are represented by $\Delta B$.

$$S_n = \left(\rho_W e^{i\phi_V} + \rho_F C_{sh}(t_n)\right) e^{-i\gamma \Delta B t_n} e^{-t_n/T_2^*} \quad\quad \text{Eq. 1a}$$

$$C_{sh}(t_n) = \sum_k \alpha_k e^{i2\pi \Delta f_{k} t_n} \quad \text{where} \quad \sum_k \alpha_k = 1 \quad\quad \text{Eq. 1b}$$

We considered water and fat components as complex values composed of magnitude ($M_W$ and $M_F$) and phase ($\phi_W$ and $\phi_F$). Therefore, we can represent $\rho_W=M_W e^{i\phi_W}$ and $\rho_F=M_F e^{i\phi_F}$, then, the MRI signal in each voxel can be described as shown in Eq. (2).

$$S_n = \left(M_W e^{i\left[\phi_W + \phi_V\right]} + M_W e^{i\phi_W} C_{sh}(t_n)\right) e^{-i\gamma \Delta B t_n} e^{-t_n/T_2^*} \quad\quad \text{Eq. 2}$$

### Phase-contrast T2*-IDEAL method

This method requires acquiring a gradient echo multi-echo sequence of two echo trains preceded by two bipolar gradients of opposite polarity. Then, we assemble all the echoes and apply the T2*-IDEAL algorithm for three chemical species: two different water species with positive and negative polarity for velocity encoding and static fat species. The model assumes a unique $\Delta B$ and T2*. Fig. 1 summarizes the PC T2*-IDEAL method and Fig. 2 shows a diagram of the pulse sequence implementation.

![Fig1](<Fig_PC_T2IDEAL/Fig1.png>)
Figure 1: Diagram of PC T2*-IDEAL method. We performed two IDEAL acquisitions with bipolar gradients of opposite polarities. We separated the water and fat components of each acquisition. We estimated the fat component as the magnitude of the fat complex image and the water component as the average magnitudes of both water complex images obtained. We performed 2D PC-MRI using the two water components to estimate the velocity images.

![Fig2](<Fig_PC_T2IDEAL/Fig2.png>)
Figure 2: Pulse sequence diagram of the PC T2*-IDEAL sequence. Velocity encoding gradients are applied immediately after RF excitation, followed by three readout gradients. **(B)** shows the velocity encoding gradients are applied with opposite polarity and the TEs are displaced by a temporal shift to obtain six different TEs for water-fat separation.

Iterative least-squares estimation methods for water-fat separation [4, 6] solve a least-squares optimization problem, shown in Eq. (3), to fit the acquired data $\bf S$, into a linear model for the chemical species, represented by $A \cdot \rho$, and a non-linear part that considers the $\Delta B$ and T2* effects, represented by matrix $\bf P$.

$${\bf S} = {\bf P} \left(\psi\right) \cdot {\bf A} \rho \qquad \text{where} \qquad \psi = \frac{\gamma\Delta B}{2\pi} + i\frac{1}{2\pi T_2^*} \quad\quad \text{Eq. 3}$$

We modeled the least-squares optimization problem with two water components. The first three echoes preceding by a bipolar gradient of negative polarity contribute to the first water component $\rho_{W-}$ and the fat component $\rho_{F}$, as shown in Eq. (4). The second three-echo train contributes to the second water component $\rho_{W+}$ and to $\rho_{F}$. Eq. (4) shows the least-squares problem that solves PC T2*-IDEAL.

$$\left[\begin{matrix}
S_-(t_1) \\
S_-(t_2) \\
S_-(t_3) \\
S_+(t_4) \\
S_+(t_5) \\
S_+(t_6)
\end{matrix}\right] = {\bf P}(\psi)\cdot \left[\begin{matrix}
1 & 0 & C_{sh}(t_1) \\
1 & 0 & C_{sh}(t_2) \\
1 & 0 & C_{sh}(t_3) \\
0 & 1 & C_{sh}(t_4) \\
0 & 1 & C_{sh}(t_5) \\
0 & 1 & C_{sh}(t_6)
\end{matrix}\right] \cdot \left[\begin{matrix}
\rho_{W_0} \\
\rho_{W_V} \\
\rho_{F}
\end{matrix}\right]$$

To increase the SNR of the water component and compute the final fat fraction, we averaged the magnitudes of both water complex images obtained. Finally, we performed 2D PC-MRI using both water components as in standard phase contrast MRI.

### Experiments

#### Numerical phantom experiments

**Impact of fat on velocity measurement**

To determine velocity bias in the presence of fat, relative to the ground truth, we used Monte Carlo simulations in PC T2*-IDEAL, following the approach of Johnson et al. [16]. Our simulations involved 16 single pixels using 16 different fat fraction values evenly spaced between 0 and 0.5. In each simulation we performed 10,000 realizations for each of the 16 distinct velocity values evenly spaced between 0 cm/s and 100 cm/s (160,000 realizations in total), and the velocity encoding (VENC) was set at 100 cm/s. For each realization, we assigned random values of $\Delta B$ using a uniform distribution, ranging from -1.65 parts per million (ppm) to 1.65 ppm. For each realization, we simulated multiple echo signals. These simulations were based on a multi-peak model that considered T2* decay, with values spanning from 10ms to 200ms and Gaussian noise. We compared simulations using SNRs of 100 and 20. We computed the SNR as the magnitude of the signal divided by the standard deviation of Gaussian noise.

Subsequently, using the same parameters of previous Monte Carlo simulations, we performed 16 single-pixel simulations using 16 different velocity values evenly spaced between 0 cm/s and 100 cm/s, the VENC was set at 100 cm/s. In each simulation we performed 10,000 realizations for each of the 16 distinct fat fractions values evenly spaced from 0 to 1. To evaluate the simulation results, we calculated the velocity-to-noise ratio (VNR). The VNR was computed using the formula shown in Eq. (5) [27].

$$\text{VNR} = \frac{\pi}{\sqrt{2}} \cdot \frac{V}{\text{VENC}} \cdot \text{SNR} \quad\quad \text{Eq. 5}$$

**Numerical in-silico phantom**

We evaluated the PC T2*-IDEAL in a numerical phantom of 13 vials with water-fat compositions from 0 to 1 fat fraction. We incorporated three vials containing 100\% water and uniform velocities (two at 80 cm/s, while the third one at 40 cm/s). To further enhance the realism of our phantom, we introduced T2* decay from 10ms in fat fraction 1 to 200 ms in fat fraction 0, we interpolated linearly the T2* for different fat fraction values. We also introduced a gradient field of inhomogeneities from -70 to 70 Hz across the entire phantom, from the left upper corner to the right bottom corner.

The signal model used to construct this numerical phantom correspond to the Eq. (2). and incorporating additive Gaussian noise.

This numerical phantom considers, a multi-peak model for fat, and customizable additive complex Gaussian noise, all of which contribute to a more realistic simulation environment.

Random Gaussian noise values with zero mean and SD were added to the phantom. We tested the sensitivity to noise by performing 20 different phantom simulations using Gaussian noise with zero mean and different SD ranging from 0\% to 23.5\%.

Additionally, we conducted an experiment in which all vials in the numerical phantom were assigned non-zero fat fraction and velocity values. This setup was designed to further demonstrate the proposed method's ability to separate fat and water while accurately capturing velocity. Detailed results of this experiment are provided in Appendix A.

#### In-vivo experiments

We conducted MRI scans on 14 healthy volunteers using a 1.5T Achieva system (Philips, Best, The Netherlands). We acquired 2D axial neck images to analyze water-fat components and measure blood velocity in the carotid arteries. Informed consent was obtained from all volunteers prior to their participation in the study. Authors elects to not share data.

To enable water-fat separation and velocity encoding, we designed and implemented a 2D gradient-echo IDEAL acquisition sequence. This sequence involved incorporating bipolar gradients before the multi-echo sequences. Both sequences were equipped with velocity-compensated readout gradients. Given that the PC T2*-IDEAL method necessitates two IDEAL acquisitions, we introduced a temporal shift in the second acquisition. Consequently, we had data from six different echo times (TEs) with customizable echo spacing for water-fat separation. The first IDEAL acquisition had TEs of 1.9, 4.2, and 6.5 ms, while the second IDEAL acquisition, featuring bipolar gradients of opposite polarity and a 0.6ms shift, had TEs of 2.5, 4.8, and 7.1 ms. We experimentally tested various time shifts and found that a shift of 0.6 yielded the best results.

We compared the measurements obtained from PC IDEAL with those from standard IDEAL and 2D PC-MRI acquisitions, keeping all parameters constant. We acquired a single 8mm thick slice, spatial resolution of $0.83 \times 0.83$mm, with an in-plane matrix size of $240 \times 240$, capturing 20 cardiac phases and using a variable VENC of $110 \pm 10$cm/s, dependent on the volunteer. PC IDEAL, 2D PC-MRI, and standard IDEAL acquisitions all shared the same temporal resolution (20 cardiac phases). For the standard IDEAL acquisition, data from each TEs were recorded during each cardiac phase, and the bipolar gradient was turned off, i.e., without velocity encoding. Water-fat components were compared using images captured during a representative peak systolic cardiac phase. Flow measurements were compared by calculating the blood flow in the carotid arteries of volunteers, obtained by summing over the artery area.

The acquisition times for each acquisition where 119sec for PC T2*-IDEAL, 120sec for standard T2*-IDEAL, and 120sec for standard 2D PC-MRI. Fully sample data were acquired without using any parallel imaging acceleration during the scans. Table 1 shows a summary of the MRI acquisition parameters of the pulse sequence implementation of PC T2*-IDEAL.

Table 1: The MRI acquisition parameters.

| **Parameter** |  |
|---|---|
| Voxel size, mm | $0.83 \times 0.83 \times 8.0$ |
| Cardiac phases | $20$ |
| VENC, cm/s | $100 \pm 10$ |
| Resolution | $240 \times 240$ |
| Echo time, ms | |
| &emsp; PC T2*-IDEAL and T2*-IDEAL |  |
| &emsp; &emsp; Acquisition 1 | 1.9, 4.2, and 6.5 |
| &emsp; &emsp; Acquisition 2 | 2.3, 4.6, and 6.9 |
| &emsp; 2D PC-MRI | 2.04 |
| Acquisition time, s | |
| &emsp; PC T2*-IDEAL | 119 |
| &emsp; T2*-IDEAL | 120 |
| &emsp; 2D PC-MRI | 120 |

### Statistical assessment

We quantitatively compared the PC T2*-IDEAL method to the standard T2*-IDEAL method. We reported Mean Absolute Error (MAE$=\sum_{i=1}^n\left|x_i-y_i\right|/n$) and the Structural Similarity Index (SSIM).

In the phantom, we defined 16 regions of interest (ROIs), each encompassing an entire vial. The fat fraction in the phantom was reported as the median and range across the vials, and the MAE was calculated for all ROIs simultaneously.

In in-vivo data, we manually delineated three ROIs in muscle, spine, and subcutaneous fat. Fat fraction errors were assessed using median values. To compare velocity estimation, we calculated blood flow in the carotid arteries for each cardiac phase and the total blood flow per cardiac cycle in PC T2*-IDEAL and standard 2D PC-MRI images. ROIs were drawn in the standard PC images and then translated to the PC T2*-IDEAL method. In the case of motion, manual adjustments to the ROI were required. Subsequently, we performed a Wilcoxon Signed Rank test for blood volume estimation in a cardiac cycle for both carotid arteries,  considering a $p$-value $<$ 0.05 as significant.


## Results

### Monte Carlo Simulations

We conducted Monte Carlo experiments to compare velocity bias across varying velocity values using both PC T2*-IDEAL and standard PC methods (Fig. 3A). Additionally, we assessed velocity estimation for different fat fraction values (Fig. 3B). Fig. 3A provides a comparative analysis of velocity bias across different velocity values derived from Monte Carlo simulations comparing PC T2*-IDEAL against standard PC. Similarly, Fig. 3B shows the VNR derived from Monte Carlo simulations across different fat fraction values.

Our findings revealed that PC T2*-IDEAL outperformed standard PC in velocity estimation, particularly in the presence of fat. Notably, the PC T2*-IDEAL method showed errors close to zero for fat fractions between 0 and 0.5, across almost all velocities. In contrast, standard 2D PC-MRI exhibited an increasing velocity bias as fat content increased, with the bias also growing at higher velocities. Standard 2D PC-MRI displayed a high VNR for fat fractions below 0.4 for velocities under 90\% of the VENC, however our method exhibited a high SNR for fat fractions up to 0.9.

![Fig3](<Fig_PC_T2IDEAL/Fig3.png>)
Figure 3: Monte Carlo simulations, comparison of PC T2*-IDEAL, and standard 2D PC-MRI. **(A)** Velocity bias (cm/s) vs velocity ground truth. Colors in this plot indicate the fat fraction used in each simulation. Plots show the range $\pm 15$cm/s of velocity bias to easily compare velocity bias for lower values of fat fraction. **(B)** Velocity-to-noise ratio (VNR) vs fat fraction. Colors in this plot indicate the velocity used in each simulation.

### Numerical phantom experiments

![Fig4](<Fig_PC_T2IDEAL/Fig4.png>)
Figure 4: **(A)** Scheme of the numerical in-silico phantom showing the fat fraction and velocity (cm/s) encoded in each of the vials. **(B)** Water-fat magnitude [-], phase [rad], field map of inhomogeneities [Hz], velocity images [cm/s], and T2* decay [ms] comparison between PC T2*-IDEAL method and standard T2*-IDEAL acquisition to compare water and fat components, and standard 2D PC-MRI to compare velocity images in the numerical phantom.

Numerical phantom experiments showed accurate water-fat separation and velocity estimation results for several scenarios of Gaussian noise and T2* decay using the PC T2*-IDEAL method as the solver. The phase of both water components obtained preserve the velocity encoding information with opposed polarities. This allow us to compute the velocity information in the codified direction using standard 2D PC-MRI techniques over those water-only images.

Fig. 4 shows qualitative comparisons between the PC T2*-IDEAL method and standard methods obtained from numerical simulations. Water-fat components and field maps were compared to the standard T2*-IDEAL method, and the velocities were compared to standard 2D PC-MRI.

Fig. 5A illustrates the median fat fraction, and its range obtained from the vials within the numerical phantom, which contains varying water and fat compositions. The estimated error, median, and range for fat fraction estimation was 0.00 and [0.00, 0.11] for PC T2*-IDEAL, compared to 0.00 and [0.00, 0.08] for standard T2*-IDEAL. The Mean Absolute Error (MAE) was 2.69\% for PC T2*-IDEAL, whereas it was 2.54\% for standard T2*-IDEAL. Regarding velocity estimation, the percentage error was 0.10 and [0.09, 0.11]\% for PC T2*-IDEAL and 0.10 and [0.05, 0.12]\% for standard 2D PC-MRI. The MAE for velocity estimation was 2.69 cm/s for PC T2*-IDEAL and 2.68 cm/s for standard 2D PC-MRI. It is important to note that these MAE values were calculated using all pixels within the region of interest.

Our noise analysis (Fig. 5B) revealed that standard T2*-IDEAL performs slightly better than PC T2*-IDEAL with differences less than 1.00\% comparing the estimated error in the quantification of the fat fractions for levels of noise lower than SD$=$12.5\% of Gaussian noise.

![Fig5](<Fig_PC_T2IDEAL/Fig5.png>)
Figure 5: **(A)** A quantitative comparison illustrating the estimation error based on the median values of fat fraction within the tubes of the numerical phantom. This comparison contrasts the water-fat separation performance of PC T2*-IDEAL against the standard T2*-IDEAL method. **(B)** Estimation error values were calculated by comparing the fat fractions obtained under varying levels of Gaussian noise, ranging from 0\% to 23.5\% SD. **(A and B)** The error was computed as the absolute difference between each method and ground truth values.

### In-vivo experiments

![Fig6](<Fig_PC_T2IDEAL/Fig6.png>)
Figure 6: **(A)** Comparison of water-fat components and velocity images acquired through the PC T2*-IDEAL and standard T2*-IDEAL acquisition methods for assessing water and fat components. Standard 2D PC-MRI images served as the benchmark for evaluating velocity estimation in a representative volunteer. We show images of magnitude [-], water and fat fractions [-], phase [rad], field map of inhomogeneities [Hz], and velocity images [cm/s]. **(B)** Velocity estimation profiles throughout the 20 cardiac phases in both carotid arteries for a representative volunteer. The blue lines represent blood flow estimates obtained using our proposed PC T2*-IDEAL method.

In Fig. 6A, we present images of water and fat fractions, a field map of inhomogeneities, and velocity estimation for a representative volunteer. We employed the three-chemical element T2*-IDEAL method to compare PC T2*-IDEAL and the standard T2*-IDEAL method for water-fat separation. Fig. 6B displays plots of blood flow estimated in each carotid artery across the cardiac cycle for this representative volunteer.

![Fig7](<Fig_PC_T2IDEAL/Fig7.png>)
Figure 7: **(A)** Bland-Altman plot illustrating the comparison of fat fraction estimates between the PC T2*-IDEAL method and the gold standard T2*-IDEAL method. Three distinct ROIs were employed for each volunteer in the evaluation. **(B)** A comparison of blood flow estimation in each carotid artery over the cardiac cycle across the 14 volunteers. This comparison contrasts the results obtained using the PC T2*-IDEAL method with those acquired through standard 2D PC-MRI.

When analyzing the fat fractions across all volunteers, we determined the median and range of differences between methods was 0.01 $\pm$ 0.03 for ROIs in muscle, 0.01 $\pm$ 0.06 for ROIs in the spine, and 0.01 $\pm$ 0.03 for ROIs in subcutaneous fat. Muscle and Spine ROIs showed no significant differences in a Wilcoxon Signed Rank test to compare the median values of fat fractions within the ROIs between the PC T2*-IDEAL and standard T2*-IDEAL methods ($p$-values of 0.22 and 0.67). The test revealed significant differences in the subcutaneous fat ROIs ($p$-value of 1.22e–4). Fig. 7A displays a Bland Altman plot illustrating the median values of fat fractions for PC T2*-IDEAL and standard T2*-IDEAL. Bland-Altman plot shows a mean difference between ROIs of 0.01.

The median and range MAE values, comparing fat fractions between PC T2*-IDEAL and standard T2*-IDEAL across all volunteers, were 0.06 $\pm$ 0.02. Additionally, the median and range of SSIM values for fat fraction comparison between PC T2*-IDEAL and standard T2*-IDEAL were 0.84 $\pm$ 0.07. It is worth noting that MAE and SSIM values were computed based on all pixels within the acquired region of the neck.

To quantitatively compare velocity estimation, we computed blood flow per cardiac cycle in each carotid artery across the 14 volunteers. Fig. 7B shows a Bland-Altman plot comparing blood flow estimates obtained using the PC T2*-IDEAL method versus standard 2D PC-MRI. The median and range of velocity obtained with our technique was 8.44 and [6.23, 10.6] ml, compared to 7.16 and [4.79, 8.78] ml obtained by 2D PC-MRI. We performed a Wilcoxon Signed Rank test to compare blood volume estimations, revealing significant differences in blood volume estimations of 1.45 ml per cardiac cycle between the PC T2*-IDEAL method and standard 2D PC-MRI, with a $p$-value of 3.79e–6.


## Discussion

We introduced a novel approach that combines 2D PC-MRI and T2*-IDEAL acquisitions to simultaneously obtain water-fat components and velocity images. Monte Carlo simulations have provided strong evidence that PC T2*-IDEAL surpasses standard 2D PC-MRI methods in the presence of fat. The velocity bias in standard 2D PC-MRI grows as the fat fraction increases, whereas T2*-IDEAL maintains a consistently low-velocity bias. Moreover, unlike standard 2D PC-MRI methods, the VNR plot demonstrates consistent values across various fat fraction scenarios.

Numerical phantom experiments revealed similar quantification of water-fat components between PC T2*-IDEAL and standard T2*-IDEAL methods. The estimation error, median, and range for fat fraction estimation was 0.0028 and [0.00, 0.11] for PC T2*-IDEAL, compared to 0.0016 and [0.00, 0.08] for standard T2*-IDEAL. Additionally, our comparison of MAE results for fat fraction quantification under different water-fat components showed minor discrepancies between PC T2*-IDEAL and standard T2*-IDEAL methods.

Assessing noise performance through fat fraction estimation errors demonstrated minimal differences between PC T2*-IDEAL and standard T2*-IDEAL methods for low noise levels (below 10\% SD in Gaussian noise).

In our volunteer studies, water-fat components obtained from PC T2*-IDEAL acquisitions exhibited similar results compared to standard T2*-IDEAL and 2D PC-MRI acquisitions. By employing the three-chemical element T2*-IDEAL method, we successfully recovered velocity encoding information using only water components.

Statistical analysis of fat fraction estimations indicated no significant differences between the PC T2*-IDEAL and standard T2*-IDEAL methods in assessing water-fat components for muscle and spine ROIs, though subcutaneous fat ROIs showed significant differences according to the Wilcoxon Signed Rank test, likely due to challenges in consistently selecting ROIs in the neck’s subcutaneous fat region for certain volunteers. Quantitative comparisons of fat fractions from volunteers, shown in the Bland-Altman plot (Fig. 7A), revealed variations of less than 6\% between the two methods, with a mean difference of 1.07\%, indicating that both methods provided comparable water-fat separation. These results were further supported by MAE and SSIM values.

Velocity estimation demonstrated similar results in PC T2*-IDEAL and 2D PC-MRI simulations. However, in volunteer studies, we observed a difference in the estimated velocity. The Bland-Altman plot in Fig. 7B illustrated a difference of 1.49ml per cardiac cycle in blood flow estimation. Statistical analysis of blood flow estimations confirmed these results, revealing significant differences between the PC T2*-IDEAL method and standard 2D PC-MRI. These differences warrant further investigation, as they diverged from our simulation results. While the implementation of the sequence was examined through multiple runs, we were unable to identify any issues. One key distinction between our approach and standard 2D PC-MRI is that, in our method, each water component is unaffected by field inhomogeneity. Consequently, we did not apply phase correction, which is necessary for standard 2D PC-MRI, and it was done directly on the MR scanner software. Another potential issue is related to our use of pre-processed DICOM images. The data acquisition involved multiple coil elements, but we worked with DICOM data that had already undergone coil combination. A possible source of these differences could be that the coil combination process did not perform a weighted sum across the individual coil elements. However, this would likely have affected fat measurements as well, which we did not observe in the volunteer results. Unfortunately, we did not record the raw data, which would have allowed us to implement our own reconstruction and investigate further. Future work will address this limitation. However, since the scanner was operating on an older release version that is no longer supported for research, we were unable to acquire additional data.

In the volunteer acquisitions, both PC T2*-IDEAL and standard 2D PC-MRI methods were completed in an average of 119sec and 120sec respectively, as they were conducted under cardiac gating. PC T2*-IDEAL acquisitions have the advantage of obtaining water-fat components and velocity information within the same time frame as a standard 2D PC-MRI acquisition. We used a thick slice (8mm) in our acquisitions; however, this value can be adjusted to smaller sizes to suit different requirements. No acceleration techniques were used during the scans.

Previous research has demonstrated using readout gradients for velocity encoding in velocity measurement [28]. Nonetheless, multi-echo gradient readouts restrict velocity measurement to in-plane velocities, and the VENC setup poses challenges due to gradient amplitude and bandwidth constraints. Incorporating bipolar gradients allows for velocity measurement in customizable directions, effectively addressing these limitations.

The signal model assumes that all water has the same velocity. Incorporating a non-moving tissue component could enhance the model’s realism. However, we assume that any stationary water contribution is already accounted for within the existing model framework. That said, the model cannot handle water with different velocities within the same pixel. Future work could refine this approach by explicitly integrating a third, non-moving component to better represent tissue contributions with varying velocities. This study has some limitations. We assumed no phase-wrapping artifacts in the proposed PC T2*-IDEAL technique in the water-fat separation process, although we did not see phase-wrapping artifacts in volunteers. We introduced an arbitrary shift between the two multi-echo acquisitions (0.6ms). This shift was chosen to create a difference between the sets of TEs acquired, longer shifts increase the length of the last TE reducing the SNR, however this TE is shorter than in a traditional 6 echoes acquisition that is usually required for the IDEAL technique. Finally, the sample size of volunteers is limited, and the resolution of the images acquired do not allow measuring the performance of the proposed method in a water-fat interface.


## Conclusion

We introduced a novel approach that enables concurrently acquiring water-fat components and velocity images by merging 2D PC-MRI and T2*-IDEAL imaging techniques. Through a comprehensive evaluation, we have substantiated the efficacy of this approach through both numerical phantom experiments and imaging of healthy volunteers. Our findings demonstrated that the PC T2*-IDEAL method, compared to the conventional T2*-IDEAL method, delivers similar results in imaging water-fat components and velocity measurements in simulations. However, when estimating velocity information from in vivo experiments, our results indicated differences between the PC T2*-IDEAL method and the standard 2D PC-MRI method, which require further investigation.


## Appendix

### A. Numerical phantom experiments with velocity and fat fraction in vials

![FigS1](<Fig_PC_T2IDEAL/FigS1.png>)
Figure A.1: Water-fat magnitude [-], phase [rad], field map of inhomogeneities [Hz], velocity images [cm/s], and T2* decay [ms] comparison between PC T2*-IDEAL methods and a standard T2*-IDEAL acquisition to compare water and fat components, and a standard 2D PC-MRI to compare velocity images in the numerical phantom.

This section presents results for numerical phantom simulations for PC T2*-IDEAL with velocity in the vials containing water and fat components.

Fig. A.1 shows qualitative comparisons between the PC T2*-IDEAL method and standard methods obtained from numerical simulations.

Fig. A.2 shows the difference in fat fraction in each of the vials of the numerical phantom that have different concentrations of water and fat. Quantitative comparison with the ground truth of the numerical phantom using the median values of the ROIs in the vials showed median and range fat fraction difference of 0.00 and [0.00, 0.11] for PC T2*-IDEAL compared to 0.00 and [0.00, 0.08] obtained in standard T2*-IDEAL. We obtained a MAE of 2.68\% of fat fraction in PC T2*-IDEAL, compared to 2.54\% of fat fraction obtained in standard T2*-IDEAL. For the velocity, we obtained a median and range error of 0.32 and [0.04, 29.85]\% for PC T2*-IDEAL, compared to 18.83 and [0.05, 174.93]\% obtained in standard 2D PC-MRI. The MAE obtained in the velocity estimation for PC T2*-IDEAL was 7.69 cm/s, compared to 25.60 cm/s obtained in standard 2D PC-MRI.

![FigS2](<Fig_PC_T2IDEAL/FigS2.png>)
Figure A.2: Quantitative comparison of error obtained from the fat fraction in the tubes of the numerical phantom. We compared PC T2*-IDEAL and standard T2*-IDEAL results.


## References

1. Dixon WT. Simple proton spectroscopic imaging.. Radiology. 1984;153:189-194. PMID: 6089263.

2. Glover GH, Schneider E. Three￿point dixon technique for true water/fat decomposition with B0 inhomogeneity correction. Magnetic Resonance in Medicine. 1991;18.

3. Ma J. Dixon techniques for water and fat imaging. Journal of Magnetic Resonance Imaging. 2008;28.

4. Reeder SB, Wen Z, Yu H, et al. Multicoil Dixon Chemical Species Separation with an Iterative Least-Squares Estimation Method. Magnetic Resonance in Medicine. 2004;51.

5. Reeder SB, McKenzie CA, Pineda AR, et al. Water-fat separation with IDEAL gradient-echo imaging. Journal of Magnetic Resonance Imaging. 2007;25.

6. Yu H, McKenzie CA, Shimakawa A, et al. Multiecho reconstruction for simultaneous water-fat decomposition and T2* estimation. Journal of Magnetic Resonance Imaging. 2007;26.

7. Corrias G, Krebs S, Eskreis-Winkler S, et al. MRI liver fat quantification in an oncologic population: the added value of complex chemical shift-encoded MRI. Clinical Imaging. 2018;52.

8. Hutton C, Gyngell ML, Milanesi M, Bagur A, Brady M. Validation of a standardized MRI method for liver fat and T2 quantification. PLoS ONE. 2018;13.

9. Brown RW, Cheng YCN, Haacke EM, Thompson MR, Venkatesan R. MR Angiography and Flow Quantificationch. 24, :701-737. John Wiley & Sons, Ltd 2014.

10. Jarral OA, Tan MK, Salmasi MY, et al. Phase-contrast magnetic resonance imaging and computational fluid dynamics assessment of thoracic aorta blood flow: A literature review. European Journal of Cardio-thoracic Surgery. 2020;57.

11. Thompson RB, McVeigh ER. Fast measurement of intracardiac pressure differences with 2D breath-hold phase-contrast MRI. Magnetic Resonance in Medicine. 2003;49.

12. Montalba C, Urbina J, Sotelo J, et al. Variability of 4D flow parameters when subjected to changes in MRI acquisition parameters using a realistic thoracic aortic phantom. Magnetic Resonance in Medicine. 2018;79.

13. Sotelo J, Urbina J, Valverde I, et al. 3D Quantification of Wall Shear Stress and Oscillatory Shear Index Using a Finite-Element Method in 3D CINE PC-MRI Data of the Thoracic Aorta. IEEE Transactions on Medical Imaging. 2016;35.

14. Sotelo J, Urbina J, Valverde I, et al. Three-dimensional quantification of vorticity and helicity from 3D cine PC-MRI using finite-element interpolations. Magnetic Resonance in Medicine. 2018;79.

15. Sotelo J, Valverde I, Martins D, et al. Impact of aortic arch curvature in flow haemodynamics in patients with transposition of the great arteries after arterial switch operation. European Heart Journal Cardiovascular Imaging. 2022;23.

16. Johnson KM, Wieben O, Samsonov AA. Phase-contrast velocimetry with simultaneous fat/water separation. Magnetic Resonance in Medicine. 2010;63.

17. Denecken E, Arrieta C, Mella H, Uribe S. Simultaneous acquisition of water-fat concentrations and velocity images using a Phase-contrast Three-point Dixon method. in Proceedings of the Joint Annual Meeting ISMRM-ESMRMB 2022 & ISMRT Annual Meeting 2022.

18. Denecken E, Arrieta C, Mella H, Uribe S. Simultaneous acquisition of water-fat concentrations and velocity images using a Phase-contrast T2*-IDEAL method. in Proceedings of the Joint Annual Meeting ISMRM-ESMRMB 2022 & ISMRT Annual Meeting 2022.

19. Liu CY, Redheuil A, Ouwerkerk R, Lima JA, Bluemke DA. Myocardial fat quantification in humans: Evaluation by two-point water-fat imaging and localized proton spectroscopy. Magnetic Resonance in Medicine. 2010;63.

20. Pruente R, Restrepo CS, Ocazionez D, Suby-Long T, Vargas D. Fatty lesions in and around the heart: A pictorial review. British Journal of Radiology. 2015;88.

21. Caussy C, Reeder SB, Sirlin CB, Loomba R. Noninvasive, Quantitative Assessment of Liver Fat by MRI-PDFF as an Endpoint in NASH Trials. Hepatology. 2018;68.

22. Tang A, Tan J, Sun M, et al. Nonalcoholic fatty liver disease: MR imaging of liver proton density fat fraction to assess hepatic steatosis. Radiology. 2013;267.

23. Vu KN, Gilbert G, Chalut M, Chagnon M, Chartrand G, Tang A. MRI-determined liver proton density fat fraction, with MRS validation: Comparison of regions of interest sampling methods in patients with type 2 diabetes. Journal of Magnetic Resonance Imaging. 2016;43.

24. Hernando D, Liang ZP, Kellman P. Chemical shift-based water/fat separation: A comparison of signal models. Magnetic Resonance in Medicine. 2010;64.

25. Wang X, Hernando D, Reeder SB. Sensitivity of chemical shift-encoded fat quantification to calibration of fat MR spectrum. Magnetic Resonance in Medicine. 2016;75.

26. Yu H, Shimakawa A, McKenzie CA, Brodsky E, Brittain JH, Reeder SB. Multiecho water-fat separation and simultaneous R*2 estimation with multifrequency fat spectrum modeling. Magnetic Resonance in Medicine. 2008;60.

27. Lee AT, Pike GB, Pelc NJ. Three￿Point Phase￿Contrast Velocity Measurements with Increased Velocity￿to￿Noise Ratio. Magnetic Resonance in Medicine. 1995;33.

28. Grinstead J, Sinha S. In-plane velocity encoding with coherent steady-state imaging. Magnetic Resonance in Medicine. 2005;54.

----