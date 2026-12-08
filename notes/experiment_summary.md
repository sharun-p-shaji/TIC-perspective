# Experiment summary (passivation study)
Source: `C:\Users\shaj\OneDrive - ZHAW\Experiments\BACE_traps_invistigation\real_runs\Fuxiang_passivation_study_C60` (`make_publication_figures.py`, `publication_figures/`).
Devices: non-passivated C26_P2, passivated C27_P2 (one device each). PCBM-passivated C10_1 not used.
Protocol: dark; V_pre 0.2, 0.4, 0.8, 1.0 V (0.6 V non-passivated only; 1.2, 1.4 V passivated only); t_pre 1 ms - 300 s (39 values); extraction at 0 V for ~80 s; precondition current recorded during 300 s prebias.
Processing: drop first sample after the step and overflow samples; drop 3 samples after each range change and |I| < 0.1 % of range; spike removal; median in log-time bins (25/decade). Precondition currents binned only, < 3e-11 A = noise floor.

## Key observations (read from figures)
- Non-passivated, prebias current: 1.0 V ~5e-4 A until ~0.3 s, falls to ~4.5e-5 A by ~5 s (~10x); 0.8 V ~1.5e-4 -> ~3e-6 A (~50x).
- Passivated, prebias current: 1.0 V 2.5e-6 -> 1e-5 A (slight rise); 0.8 V ~0.5-1.4e-6 A; 1-2 orders lower than non-passivated.
- Non-passivated I(1 ms): 1.0 V ~2 -> 23 uA (t_pre ~ 50 ms) -> 1.5 uA (300 s); 0.8 V ~1.5 -> 13 uA (~0.1-0.15 s) -> 1.3 uA. 0.2, 0.4 V: weak monotonic rise.
- Passivated I(1 ms): ~0.1-1 uA, nearly flat in t_pre at all biases (1.0 V noisy).
- Transients non-passivated 0.8/1.0 V: early (< 5 ms) current decreases at long t_pre; tail 10 ms - 100 s grows with t_pre; curves cross near 10 ms. Residual fold near 5 ms (check if real).
- Transients passivated: ordered family, tail grows smoothly with t_pre.
- Earlier, independent data set (Reference and HTL/BCP-free, 5-40 C, V_pre 1.0 V): I_init peaks at t_pre = 0.1 s and drops (Reference to 0.17-0.24 of peak by 10 s).
