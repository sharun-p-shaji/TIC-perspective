# Perspective: time dependence of the transient ion current (TIC / BACE)

Working title: **Longer Is Not Safer: Interfacial Charging and Trap Filling Distort Transient Ion Current Measurements of Mobile Ions in Perovskite Solar Cells**

Authors: Sharun Parayil Shaji, *co-authors TBD*, Wolfgang Tress (ZHAW / UZH)

## Core message
Conventional TIC/BACE preconditions for a long time (often 300 s) on the assumption that a longer precondition can only bring the ions to steady state.
Drift-diffusion simulations show that mobile ions alone make the TIC signal rise monotonically with precondition time, whereas slow traps at the perovskite/C60 interface produce a peak (t_pre ≈ 0.1 s) followed by a drop.
The traps charge after the ions have screened the bulk field, form an ion–trap dipole, reduce injection (precondition current collapses) and lower the extracted ionic current and charge.
Measurements on a non-passivated device show exactly this (I at 1 ms rises ~10x, then falls ~15x by 300 s; precondition current collapses 10–50x), while a passivated device is almost independent of t_pre.
So a long precondition reads out a trap-charged state and underestimates the transient ionic current and the mobile ion density.

## Repository layout
```
manuscript/
  main.tex              preamble, title, \input of sections
  sections/             one file per section (00_abstract ... 08_methods)
  references.bib        verified references (DOIs checked 2026-12-08)
figures/
  fig1_transients_simulation.png              Fig. 1, Setfos simulations (transient_paper_figure.py)
  Fig2a_prebias_and_I1ms_experiment.png       Fig. 2, precondition current and I(1 ms) vs t_pre
  Fig2b_extraction_transients_experiments.png Fig. 3, extraction transients, all t_pre
notes/
  outline.md            argument, figure plan, open points and TBD list
  simulation_summary.md key numbers from the Setfos study
  experiment_summary.md key numbers from the passivation measurements
  sources.md            where the data, scripts and figures come from
.github/workflows/build.yml  compiles the PDF on every push (artifact: perspective.pdf)
```

## Build
```
make            # latexmk -pdf, output: manuscript/main.pdf
make clean
```
Requires a TeX distribution with `latexmk`, `siunitx`, `natbib`, `mhchem`, `lineno`.

## Conventions
- One sentence per line in the `.tex` files, so diffs show sentence-level changes.
- `\TBD{...}` marks missing information; it prints in red. `grep -rn TBD manuscript/` lists all of them.
- Figures are copied PNGs for now; replace with the vector PDFs from the source folders before submission (see `notes/sources.md`).
- Your own opening paragraph of the introduction is kept verbatim between comment markers in `sections/01_introduction.tex`.

## Push to GitHub
The repository was created locally. To put it on GitHub, create an empty private repository (no README) named `TIC-perspective` at https://github.com/new, then in this folder:
```
git remote add origin https://github.com/<your-user>/TIC-perspective.git
git push -u origin main
```
