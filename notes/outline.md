# Outline and open points

## Argument (one line per section)
1. Introduction: author's opening paragraph (verbatim) + literature context (field screening and stability, TL capacitance limit, conductivity) + the untested premise: Q is independent of t_pre once ions are at steady state.
2. Standard picture: Eq. N_ion = Q/(q f_d d), tau_ion = eps/(q mu N); three implicit assumptions (charge is ionic; steady state of ions alone; nothing else evolves).
3. Simulations (Fig. 1): ions only -> monotonic rise (all scans, max drop 0.01 %); + slow C60-interface traps -> peak at ~0.1 s and drop; mechanism = ion-trap dipole at C60, injection falls, J_pre peaks then decays; trap depth decides lost (deep) vs delayed (0.2-0.3 eV) charge.
4. Experiment (Figs. 2, 3): non-passivated: J_pre collapses 10-50x after ~0.3 s; I(1 ms) rises ~10x to t_pre ~ 0.05-0.1 s then falls ~15x by 300 s; early transient falls while slow tail grows (curves cross at ~10 ms). Only at 0.8/1.0 V. Passivated: flat.
5. Consequences: long t_pre underestimates N_ion by 3-5x on top of the TL limit (sim); conductivity also underestimated; window dependence; apparent Ea depends on t_pre; measurement history.
6. Recommendations: t_pre series, record J_pre, V_pre vs V_FB, two windows, sweep order/rest, temperature, interface variants, DD with traps.
7. Outlook: identity of the slow states; operando FIB-SEM / KPFM; quantitative fit of t_pre x V_pre x T.

## Suggested edits to the author's opening paragraph (not applied)
- "at the current goes to the baseline" -> "as the current returns to the baseline".
- "essential and transient ion current" -> "essential, and transient ion current".

## Open points (also marked \TBD in the text; `make tbd` lists them)
- Co-authors and order; affiliations; corresponding e-mail.
- Device details: composition, stack, thicknesses, passivation treatment and where it acts, area, number of devices, fabrication (F. Ji?).
- Measurement details: instrument, temperature, atmosphere, order of the t_pre sweep and rest time.
- Flat-band voltage of the measured devices (sim stack: V_FB = 0.77 V).
- Include the temperature-dependent reference/HTL-BCP-free data set (Activation_energy) as SI?
- FIB-SEM results if available.
- Quantitative gap: measured effects (10x) larger than simulated (2x). Fit or state clearly as qualitative.
- Single device per condition -> add devices / error bars across devices.
- Replace PNG figures with vector PDFs; currents in A should become current densities (need area).
- Possibly add a schematic (Fig. 0/TOC): ion accumulation + trap charging at C60, dipole, injection barrier.
- Target journal and template (generic article class for now; e.g. ACS Energy Letters Perspective, Joule Perspective).
- Citations: removed for now; every place that needs one is marked \TBD{cite}. Add together later.

## SEM cross-section under bias (SI only, not a focus)
- C447, 1.2 V / 100 s. Perovskite bulk follows bias promptly (-34 % -> -33 % during bias, -3 to -4 % after).
- ITO/contact region: recovers ~10 points during bias (-35 -> -25 %), then +10 % after switch-off, growing to +20 % over 150 s while current is at baseline.
- Beam-only baseline (first 75 s): bulk and ITO interior change <= 1 %. Edges (C60 line, rows above ITO) are beam-sensitive (+17 %, +8 %): not used.
- Caveat: ITO change is larger towards the glass side; charge in the glass may contribute. Do not attribute to charge in the ITO.
- Open controls: beam blanked after bias; beam-only for ~330 s on a fresh spot; repeated bias; bias below V_FB; shorter bias.
