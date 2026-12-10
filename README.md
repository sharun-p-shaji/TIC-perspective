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
  supplementary.tex     Supplementary Information (Fig. S1: SEM cross-section under bias); main.tex refers to it via xr
  sections/             one file per section (00_abstract ... 08_methods)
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
make            # builds manuscript/supplementary.pdf, then manuscript/main.pdf
make clean
```
Requires a TeX distribution with `latexmk`, `siunitx`, `mhchem`, `lineno`.

## Conventions
- One sentence per line in the `.tex` files, so diffs show sentence-level changes.
- `\TBD{...}` marks missing information; it prints in red. `\TBD{cite}` marks where a reference is needed (citations are added later). `grep -rn TBD manuscript/` lists all of them.
- Figures are copied PNGs for now; replace with the vector PDFs from the source folders before submission (see `notes/sources.md`).
- Your own opening paragraph of the introduction is kept verbatim between comment markers in `sections/01_introduction.tex`.

## Push to GitHub
The repository was created locally. To put it on GitHub, create an empty private repository (no README) named `TIC-perspective` at https://github.com/new, then in this folder:
```
git remote add origin https://github.com/<your-user>/TIC-perspective.git
git push -u origin main
```

## Supplementary Information and cross-references
`manuscript/supplementary.tex` is a separate document. `main.tex` loads `xr-hyper` and `\externaldocument{supplementary}`, so
`Supplementary Figure~\ref{fig:sem-c447}` prints "S1". This needs `supplementary.aux`:
- locally, `make` compiles the supplementary first;
- on Overleaf, `latexmkrc` (repository root) compiles it automatically. If the reference shows "??", set
  `supplementary.tex` as the main document once, compile, then switch back to `main.tex` and recompile.
