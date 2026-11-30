# Kalman Filtering for Sample Entropy Noise Reduction in EEG

A biomedical signal processing course project investigating the reduction of measurement variability in sample entropy (SampEn) time series using Kalman filtering. The project implements the approach described by [Zhang et al. (2024)](https://doi.org/10.1371/journal.pone.0305872) and explores a modified filter with window-specific measurement variance. Experiments include simulated nonlinear signals and real sleep and epilepsy EEG recordings.

## Method

1. Divide the signal into complete, non-overlapping 5-second windows.
2. Compute sample entropy (embedding dimension `m = 2`, tolerance `r = 0.15 × SD`, delay `tau = 1`) and the supplied variance estimator for each window.
3. Filter the resulting entropy series (not the raw EEG) using a scalar random-walk Kalman model (`A = H = 1`). The standard filter uses `Q = 0.1` and `R = 0.5`. The modified filter uses `R(k) = estimated variance(k)` and `Q = alpha × mean(R)`, with `alpha = 0.1` in the supplied scripts.
4. Compare variance reduction against a causal five-point moving average and EWMA (`alpha = 0.5`).

Variance reduction rate (VRR) = `100 × (var(original) − var(filtered)) / var(original)`. This measures reduction in variability, not accuracy relative to known true entropy.

## Experiments

| Signal | Configuration |
|---|---|
| 1/f noise | 50,000 samples, 100 Hz, random seed 48 |
| Logistic map | r = 3.9, initial value 0.5, 1,000 transient samples discarded |
| Rössler system | a = 0.38, b = 0.2, c = 5.7, fourth-order Runge–Kutta, step 0.01 s |
| Sleep EEG | Four Sleep-EDF recordings, first EEG channel, 100 Hz |
| Epilepsy EEG | CHB-MIT chb01_03.edf, channels 5–8, 256 Hz |

## Archived results

Archived VRRs verified against the original MATLAB output screenshots and modified-filter plots (percentages, not a rerun). See [`vrr_verified.csv`](results/archived/vrr_verified.csv) and the [archived results index](results/archived/README.md). The report-only transcription is preserved separately. To recreate the comparison plot without EEG data or the external entropy function, run `run('results/archived/plot_reported_vrr.m')` in MATLAB from the repository root.

| Dataset | Recording/channel | MA | EWMA | KF | Modified KF |
|---|---|---:|---:|---:|---:|
| Sleep | SC4001E0 | 23.07% | 31.52% | 31.95% | 30.41% |
| Sleep | SC4011E0 | 50.11% | 41.38% | 51.05% | 51.07% |
| Sleep | SC4021E0 | 52.33% | 42.43% | 52.73% | 53.73% |
| Sleep | SC4032E0 | 38.16% | 30.92% | 39.14% | 44.29% |
| Epilepsy | FP1-F3 | 29.88% | 24.19% | 30.47% | 35.03% |
| Epilepsy | F3-C3 | 13.71% | 11.20% | 13.77% | 13.71% |
| Epilepsy | C3-P3 | 14.56% | 11.89% | 14.54% | 15.55% |
| Epilepsy | P3-O1 | 12.86% | 10.32% | 12.86% | 13.90% |

![Comparison of reported variance reduction rates](results/archived/vrr_comparison.png)

The modified filter yielded greater archived VRR than the fixed filter in six of eight recording/channel comparisons, but not in every case. These examples are descriptive, not a population-level validation. Greater VRR can also result from excessive smoothing; retention of relevant entropy changes requires separate evaluation.

### Original experimental figures

**Simulated nonlinear signal: logistic map (r = 3.9)**

![Original logistic map results](results/archived/original_figures/simulated_signals/LM_r3.9.png)

**Sleep EEG: SC4021E0, comparison with MA and EWMA**

![Original sleep EEG benchmark](results/archived/original_figures/sleep_eeg/SC4021E0_Comp.png)

**Epilepsy EEG: FP1-F3, modified Kalman filter**

![Original modified Kalman filter results](results/archived/original_figures/epilepsy_eeg/MKF_chb01_Ch5.png)

All 41 original PNG files, including white/pink/1/f noise, logistic maps, Rössler systems, EEG plots and numerical output screenshots, are in the [results index](results/archived/README.md). The current simulation scripts retain their supplied default settings; some figures represent additional historical parameter settings.

## Repository structure

```text
experiments/       # Individual standard, modified and benchmark scripts
functions/         # Windowed entropy, Kalman filters, EWMA, EDF loading and shared workflow
third_party/       # Licensed 1/f noise generator and external entropy dependency setup
results/archived/  # Verified VRR table, comparison chart and original figures
tests/             # MATLAB smoke checks
.gitignore         # Excludes local datasets, dependencies and generated outputs
```

## Setup and usage

MATLAB R2020b or later is recommended; EEG experiments require Signal Processing Toolbox (`edfread`, `edfinfo`). The simulated experiments do not require EDF data.

Before running experiments, download [`SampEnVar.m`](https://github.com/nwu-zn/KF-EN/blob/main/SampEnVar.m) from the authors’ repository and save it as `third_party/SampEnVar.m`. This is the same computational implementation used in the original project, with its original attribution restored. The source file is not bundled; see the [dependency setup](third_party/README.md). No additional code is required to view the archived results.

Run from MATLAB with this repository as the current folder:

```matlab
run('experiments/kalman_logisticmap.m');
run('experiments/kalman_powernoise.m');
run('experiments/kalman_rossler_system.m');
```

For real EEG data, download the specific files from PhysioNet under their respective access and use terms (raw recordings are not bundled):

- [CHB-MIT Scalp EEG Database v1.0.0](https://physionet.org/content/chbmit/1.0.0/)
- [Sleep-EDF Database Expanded](https://doi.org/10.13026/C2X676)

Expected layout:

```text
data/
├── chbmit/chb01/chb01_03.edf
└── sleep-edfx/sleep-cassette/
    ├── SC4001E0-PSG.edf
    ├── SC4011E0-PSG.edf
    ├── SC4021E0-PSG.edf
    └── SC4032E0-PSG.edf
```

```matlab
run('experiments/benchmark_epilepsy.m');
run('experiments/kalman_modified_epilepsy.m');
run('experiments/benchmark_sleep.m');
run('experiments/kalman_modified_sleep.m');
```

Edit `selection` at the top of each EEG script to choose a different channel or recording. Use the same selection when comparing methods: the standard and benchmark sleep scripts default to SC4032E0, whereas the modified sleep script defaults to SC4021E0, as in the original scripts. Sleep segments are preserved in `functions/load_example_eeg.m`. Results are written to `results/runs/` (ignored by Git), including a metrics CSV, entropy series MAT file and figure. The original standard-filter scripts are also available as `kalman_sleep.m` and `kalman_epilepsy.m` in `experiments/`.

To run the included checks:

```matlab
addpath('tests'); test_filters;
```

## Limitations and reproducibility

- The upstream dependency retains the original variance-estimation heuristic, which has not been independently validated against the paper's theoretical estimator. It is restricted to dimension 2, as used in the original experiments.
- The modified filter uses the mean of all window variances to set Q; this is an offline implementation, not a strictly online adaptive filter.
- No-match windows may give nonfinite entropy; invalid variance inputs are reported rather than silently replaced. The original data and MATLAB runtime were not available during cleanup, so the refactored experiments have not been executed or numerically revalidated.
- Original MATLAB screenshots resolved two report transcription errors: SC4021E0 original variance is 0.124 (not 0.0124), and SC4001E0 standard KF VRR is 31.95% (not 31.59%). See [reproducibility notes](REPRODUCIBILITY.md).
- This is educational research code, not a clinical diagnostic or seizure-detection system.

## References

- Zhang, N., et al. (2024). *Kalman filtering to reduce measurement noise of sample entropy: An electroencephalographic study*. PLOS ONE, 19(7), e0305872. [DOI](https://doi.org/10.1371/journal.pone.0305872).
- Guttag, J. (2010). CHB-MIT Scalp EEG Database (v1.0.0). PhysioNet. [DOI](https://doi.org/10.13026/C2K01R).
- Kemp, B., et al. (2000). *Analysis of a sleep-dependent neuronal feedback loop: the slow-wave microcontinuity of the EEG*. IEEE Transactions on Biomedical Engineering, 47(9), 1185–1194. [DOI](https://doi.org/10.1109/10.867928).
- Sleep-EDF Database Expanded. PhysioNet. [DOI](https://doi.org/10.13026/C2X676).
- Little, M. A., et al. (2007). *Exploiting nonlinear recurrence and fractal scaling properties for voice disorder detection*. BioMedical Engineering OnLine, 6:23. [DOI](https://doi.org/10.1186/1475-925X-6-23).
- Lee, K. (2012). [Sample Entropy](https://www.mathworks.com/matlabcentral/fileexchange/35784-sample-entropy). MATLAB Central File Exchange. Original sample entropy implementation credited in the KF-EN source.

See [THIRD_PARTY.md](THIRD_PARTY.md) for software attribution and component licenses.
