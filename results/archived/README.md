# Archived results

These results are original historical MATLAB outputs from the course project, not new experiments. All 41 supplied PNGs are preserved without image edits.

- [`vrr_verified.csv`](vrr_verified.csv): benchmark VRRs verified against numerical output screenshots; modified-filter VRRs verified against original plot titles.
- [`vrr_reported.csv`](vrr_reported.csv): unchanged transcription of the report (Tables 1–4).
- [`benchmark_variances.csv`](benchmark_variances.csv): rounded original and filtered variance values transcribed from the eight numerical output screenshots.
- [`vrr_comparison.png`](vrr_comparison.png): updated comparison based on verified values. Run `plot_reported_vrr.m` to recreate a comparison in MATLAB without EEG data.

Two report transcription errors were resolved: SC4021E0 original variance is 1.24E-01, not 1.24E-02; SC4001E0 KF VRR is 31.95%, not 31.59%. No full-precision arrays or raw EEG files were provided.

## Original figures

The simulated figures include additional historical parameter settings beyond the defaults in the supplied experiment scripts. Noise names and legacy spelling in the file names are retained as supplied.

### Simulated signals

- [1_fNoise](original_figures/simulated_signals/1_fNoise.png)
- [LM_r3.57](original_figures/simulated_signals/LM_r3.57.png)
- [LM_r3.77](original_figures/simulated_signals/LM_r3.77.png)
- [LM_r3.9](original_figures/simulated_signals/LM_r3.9.png)
- [PinkNoise](original_figures/simulated_signals/PinkNoise.png)
- [Rossel_c2.5](original_figures/simulated_signals/Rossel_c2.5.png)
- [Rossel_c4](original_figures/simulated_signals/Rossel_c4.png)
- [Rossel_c5.7](original_figures/simulated_signals/Rossel_c5.7.png)
- [WhiteNoise](original_figures/simulated_signals/WhiteNoise.png)

### Sleep EEG

- [MKF_SC4001E0](original_figures/sleep_eeg/MKF_SC4001E0.png)
- [MKF_SC4011E0](original_figures/sleep_eeg/MKF_SC4011E0.png)
- [MKF_SC4021E0](original_figures/sleep_eeg/MKF_SC4021E0.png)
- [MKF_SC4032E0](original_figures/sleep_eeg/MKF_SC4032E0.png)
- [SC4001E0](original_figures/sleep_eeg/SC4001E0.png)
- [SC4001E0_Comp](original_figures/sleep_eeg/SC4001E0_Comp.png)
- [SC4011E0](original_figures/sleep_eeg/SC4011E0.png)
- [SC4011E0_Comp](original_figures/sleep_eeg/SC4011E0_Comp.png)
- [SC4021E0](original_figures/sleep_eeg/SC4021E0.png)
- [SC4021E0_Comp](original_figures/sleep_eeg/SC4021E0_Comp.png)
- [SC4032E0](original_figures/sleep_eeg/SC4032E0.png)
- [SC4032E0_Comp](original_figures/sleep_eeg/SC4032E0_Comp.png)

### Epilepsy EEG

- [MKF_chb01_Ch5](original_figures/epilepsy_eeg/MKF_chb01_Ch5.png)
- [MKF_chb01_Ch6](original_figures/epilepsy_eeg/MKF_chb01_Ch6.png)
- [MKF_chb01_Ch7](original_figures/epilepsy_eeg/MKF_chb01_Ch7.png)
- [MKF_chb01_Ch8](original_figures/epilepsy_eeg/MKF_chb01_Ch8.png)
- [chb01_Ch5](original_figures/epilepsy_eeg/chb01_Ch5.png)
- [chb01_Ch5_Comp](original_figures/epilepsy_eeg/chb01_Ch5_Comp.png)
- [chb01_Ch6](original_figures/epilepsy_eeg/chb01_Ch6.png)
- [chb01_Ch6_Comp](original_figures/epilepsy_eeg/chb01_Ch6_Comp.png)
- [chb01_Ch7](original_figures/epilepsy_eeg/chb01_Ch7.png)
- [chb01_Ch7_Comp](original_figures/epilepsy_eeg/chb01_Ch7_Comp.png)
- [chb01_Ch8](original_figures/epilepsy_eeg/chb01_Ch8.png)
- [chb01_Ch8_Comp](original_figures/epilepsy_eeg/chb01_Ch8_Comp.png)

### MATLAB numerical output screenshots

- [SC4001E0_Comp_Results](original_figures/numerical_outputs/SC4001E0_Comp_Results.png)
- [SC4011E0_Comp_Results](original_figures/numerical_outputs/SC4011E0_Comp_Results.png)
- [SC4021E0_Comp_Results](original_figures/numerical_outputs/SC4021E0_Comp_Results.png)
- [SC4032E0_Comp_Results](original_figures/numerical_outputs/SC4032E0_Comp_Results.png)
- [chb01_Ch5_Comp_Results](original_figures/numerical_outputs/chb01_Ch5_Comp_Results.png)
- [chb01_Ch6_Comp_Results](original_figures/numerical_outputs/chb01_Ch6_Comp_Results.png)
- [chb01_Ch7_Comp_Results](original_figures/numerical_outputs/chb01_Ch7_Comp_Results.png)
- [chb01_Ch8_Comp_Results](original_figures/numerical_outputs/chb01_Ch8_Comp_Results.png)
