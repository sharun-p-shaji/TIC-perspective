# Simulation summary (Setfos 6.0.7)
Source: `C:\Users\shaj\Documents\Setfos\workspace\Lead-tin\TIC_time_dependence` (`results/README.md`, `results/BACE_DD_study_report.docx`, scripts `bace_study.py`, `transient_paper_figure.py`, `central_figure.py`).

Stack ITO 150 / PTAA 30 / CsFAPb(I,Br)3 499 / C60 100 / BCP 8 nm / Cu; V_bi 0.8 V, V_FB 0.77 V; eps_r 20; mobile cations, N = 1e17 cm-3; R_s 10 Ohm; dark.
Protocol: 0 V steady state -> V_pre (1.2 V) for t_pre (1 us - 10 s, up to 1000 s) -> 0 V; window until ionic current has decayed (>= 10 s, last decade < 1 %).

## Ions only
- Q(t_pre) rises once and saturates in every case (mobility, density, sign, two species, V_pre, SRH, IonMaxDensity); largest decrease after maximum 0.01 %.
- Baseline (mu 1e-9): Q/d 0.41 -> 1.35 mC/cm3, rise midpoint 0.31 s; t_half ~ 1/(mu N^0.64); no mu*N degeneracy.
- Ions keep moving during extraction (Q depends on window).

## + slow C60-interface traps (1e12 cm-2, C = 1e-17 cm3/s)
- Peak and drop only with ions AND traps, only C60 side; traps must be slower than ions.
- t_peak = 0.63 / 0.25 / 0.10 s for mu = 1e-9 / 3e-9 / 1e-8; 0.10-0.16 s for V_pre 0.8-1.4 V.
- Fig. 1 (mu 1e-8, V_pre 1.2 V): J_init 0.1 s -> 10 s: no traps 1.15 -> 1.53 uA/cm2; 0.2 eV 1.86 -> 1.34; 0.3 eV 1.81 -> 0.93; 0.8 eV 1.70 -> 0.91. Q/d within 100 ms: no traps 1.35; 0.8 eV 1.68 -> 0.79; late Q/d at 10 s: 0.2 eV 2.9, 0.3 eV 3.8 mC/cm3.
- Mechanism: missing charge stays trapped (no recombination during extraction, no later release for deep traps). Net trap charge +78 -> -68 nC/cm2; ions near C60 +22 -> +72 nC/cm2 (dipole); field inside perovskite at C60 -16 -> +27 kV/cm; V across C60 0.22 -> 0.10 V; J_pre peaks ~0.1 s, halves by 10 s; steady state only after ~300 s.
- Trap depth: drop only for levels empty at equilibrium and slow to empty (0.4-0.8 eV in itrapE scan; 0.3 eV gives drop within 100 ms window plus late tail).
- Below V_FB (0.6 V): no loss even after 600 s, 10x density or 100x capture.
- Apparent density N_app/N (N 1e17): ions only 5.9 %; traps max 7.7 % (0.1 s), 1.6 % at 1000 s. Factor 3-5 for N = 1e16-1e18.
- Temperature (ion Ea 0.4 eV): I_init apparent Ea 0.67 -> 0.41 eV with t_pre; Q Ea 0.4 -> ~0.05 eV; shallow-trap tail Ea = depth + capture barrier.
