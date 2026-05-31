# EML 3301 Lab Report — Formatting Notes

Source: *Lab 1 Report Sections* PDF (`.claude/Lab 1 Report Sections.pdf`)

---

## Word Limit

**3,500 words suggested** for the full report body (Abstract through Conclusion).
Appendices and References do not count toward the limit.
5–6 pages is expected to be sufficient. Wordiness actively hurts the grade —
a wordy report cannot be assessed above average. Say everything once, concisely,
with quantitative support.

---

## Document Class

The report uses **IEEE journal format** (`\documentclass[journal]{IEEEtran}`).
This drives all structural conventions below — two-column layout, automatic Roman-numeral
section numbering, built-in `abstract` and `IEEEkeywords` environments, and IEEE-style
references.

---

## Required Section Order

| Position | Heading | LaTeX mechanism |
|----------|---------|-----------------|
| 1 | **Abstract** | `\begin{abstract}` — unnumbered, above keywords |
| 2 | **Index Terms** | `\begin{IEEEkeywords}` — unnumbered, 4–6 lowercase terms |
| 3 | **I. Introduction** | `\section{Introduction}` |
| 4 | **II. Procedure** | `\section{Procedure}` |
| 5 | **III. Results** | `\section{Results}` |
| 6 | **IV. Discussion** | `\section{Discussion}` |
| 7 | **V. Conclusion** | `\section{Conclusion}` — *may be merged into Discussion* |
| 8 | **Appendices** | `\appendices` then `\section{...}` per appendix (lettered A, B, ...) |
| 9 | **References** | `\begin{thebibliography}` or BibTeX + IEEEtran style |

Roman numerals (I–V) on body sections are **automatic** in IEEEtran — do not write them manually.
Abstract, Index Terms, Appendices, and References are **unnumbered** by design.

---

## Section-Specific Content Rules

### Abstract
- Written last; ~150–250 words.
- Covers: objective, key methods, main results, conclusions.
- No citations, no figures, no equations.

### Index Terms
- 4–6 lowercase keywords reflecting the lab's core topics.
- Comma-separated; do not capitalize unless a proper noun.

### I. Introduction
Must contain two things:
1. **Clear statement of objectives:**
   - Exploration of digital data acquisition, resolution limits, and uncertainty.
   - Comparison of radius estimation by circumferential measurement and strain measurement, with consideration of resolution limits and uncertainty.
2. **Background** sufficient to understand how objectives were achieved:
   - Dynamic/digital data acquisition: discrete in time *and* in resolution (ADC)
   - ADC resolution defined quantitatively: bit depth `n`, sample window voltage range → resolution per count
   - Strain gauge → Wheatstone bridge → amplifier chain; geometric strain-to-radius relationship
   - Circumferential measurement method

### II. Procedure
- Describe the **in-lab procedure** (brief; may reference Canvas assignment for full detail).
- **Equipment must be listed and described. Figures are required** — absence of figures lowers the grade.
- **Calculation procedure** belongs here, in Introduction, or in Discussion — be consistent. Must cover:
  - How sample-window resolution is calculated
  - How strain is estimated from $V_g$
  - How radius is estimated from $V_g$
  - How radius is estimated from $V_\text{amp}$
  - How radius is estimated from circumferential measurement
  - Any other calculation or data analysis used

### III. Results
- Present data only; no interpretation (save that for Discussion).
- **Part 1 table** is required at minimum with columns:
  Sample Window | Window Resolution | $V_S$ mean, std dev, 95% CI | $V_G$ mean, std dev, 95% CI | $V_\text{amp}$ mean, std dev, 95% CI
  - Std dev is preferred; both std dev and 95% CI may appear together.
- **Part 2:** taring voltages with radii and uncertainties; radii from $V_g$, $V_\text{amp}$, and circumference, each with uncertainty.
- Uncertainty format follows the *Uncertainty Appendix* PDF on Canvas.

### IV. Discussion
Two required topics:
1. **Sample windows and ADC/DAQ performance** — effect of window size on resolution and statistics; explain saturation behavior.
2. **Footrest radius estimate** — developed uncertainty captures random error (precision); taring reduces bias error; identify remaining bias sources; find a basis for the true radius and use it to assess accuracy; compare all three radius estimates.

### V. Conclusion
- Brief summary of findings; restate whether objectives were met.
- No new data or analysis.
- *May be merged into Discussion* — check the *MOM Lab Formatting Sections* PDF on Canvas.

### Appendices
- `\appendices` macro (IEEEtran) followed by `\section{}` per appendix — auto-labeled A, B, C, ...
- **Uncertainty Analysis appendix is required.** Follow the *Uncertainty Appendix* PDF format from Canvas exactly (see detailed breakdown below).

### References
- IEEE numbered style: `[1]`, `[2]`, ... in order of first appearance in the text.
- Manual: `\begin{thebibliography}` with `\bibitem` entries.
- BibTeX alternative: `\bibliographystyle{IEEEtran}` + `\bibliography{references}`.

---

## Figures and Tables

- IEEEtran is two-column; use `\begin{figure}` (single column) or `\begin{figure*}` (spans both columns).
- Every figure and table **must** have a caption and a `\label`, and must be cited in the text.
- Figure captions go **below** the figure; table captions go **above** the table.
- Use `booktabs` rules (`\toprule`, `\midrule`, `\bottomrule`) — no vertical lines.
- **Do NOT treat tables/figures as nouns or sentence subjects** (per *MOM Lab — Formatting Sections*). Avoid "Table III reports…", "Figure 4 shows…", "\Cref{tab:x} summarises…". Reference them as objects instead: "The per-packet statistics are reported in \cref{tab:x}", "…summarised in \cref{tab:y}", or parenthetically "(\cref{fig:z})".

---

## Units and Quantities

- All values with units: `\SI{value}{\unit}` from `siunitx`.
- Uncertainty notation: `\SI[separate-uncertainty]{3.14 +- 0.05}{\meter}`.
- **Report format for all results:** `xx.x ± x.x units (95% CI)` — include "95% CI" label explicitly.

---

## Uncertainty Appendix — Required Format

Source: `Uncertainty appendix.pdf`, `MOM_lab Uncertainty propagation (1).pdf`, `MOM_lab Uncertainty direct measurments (1).pdf`

The uncertainty appendix is **mandatory** and must follow this four-component structure in order. Items may repeat information from the report body — that is expected and required.

### Component 1 — Table of Given / Instrument Uncertainties

| Column | Content |
|--------|---------|
| Name | Full descriptive name of the quantity |
| Symbol | LaTeX symbol used in equations |
| Uncertainty Value | Numerical value with units |
| Source | Where the uncertainty comes from (manufacturer, rule of thumb, etc.) |

**Lab 1 entries for this table:**
- Feeler gauge thickness $t = 0.4\,\text{mm}$ — manufacturer spec
- Adhesive/backing thickness $d = 0.03\,\text{mm}$ — manufacturer spec
- Gauge factor GF — datasheet value
- Amplifier gain — datasheet value
- $\pi$ — given constant, ≥12 significant figures required

**Source rules:**
- Manufacturer/datasheet → use vendor's implied sig figs (do not round to 2)
- Tape measure / analog ruler → `½ × smallest readable graduation` (rule of thumb)
- Dial calipers, micrometers → do **not** use rule of thumb; use manufacturer spec
- DAQ voltages → statistical (they belong in Component 2, not here)

### Component 2 — Table of Statistical Uncertainties

| Column | Content |
|--------|---------|
| Name | Quantity name |
| Symbol | Symbol |
| N | Number of samples used |
| Developed Uncertainty | Calculated $U$ with units |

**Lab 1 directly measured quantities (statistical):**
- $V_g$ — bridge differential voltage
- $V_\text{amp}$ — amplified bridge voltage
- $V_S$ — excitation voltage
- $C$ — circumference (tape measure; instrument uncertainty in Component 1, statistical in Component 2)

**Which formula to use:**

| N | Rule | Formula |
|---|------|---------|
| > 200 | Large-N Gaussian | $U = 2\sigma$ |
| 30–200 | Take more data | — |
| < 30 | t-distribution | $U = t \cdot (S_x / \sqrt{N})$ |

DAQ sends 2,500 samples per block → N = 2,500 → use $U = 2\sigma$.

**Tared voltage uncertainty:**
$$\mu_{\Delta V_g} = \mu_{V_g}\sqrt{2}$$
Valid only when $\mu_{V_g}$ is constant across loaded and tare readings — state and justify this assumption. If std devs differ, use unique values; select the largest; do NOT average.

### Component 3 — RSS Propagation Subsections

- One subsection per derived quantity (radius from $V_g$, radius from $V_\text{amp}$, radius from circumference).
- Section label format: **"RSS propagation of (eq. N)"** where N is the equation number in the report.
- Write the RSS formula symbolically (expand all partial derivatives) **before** substituting numbers.
- RSS formula: $U_r = \sqrt{\sum_i \left(\frac{\partial r}{\partial x_i}\, U_{x_i}\right)^2}$
- Monte Carlo: **NOT required for Lab 1** — all functions are analytically differentiable.

### Component 4 — Summary Table

| Column | Content |
|--------|---------|
| Variable | Name/symbol of the propagated quantity |
| Fixed/Constant or Function of Value | Does uncertainty depend on the measured value? |
| Representative Uncertainty | Numerical value (or expression if function-dependent) |
| Units | Units of the uncertainty |

Every quantity from Component 3 must appear in this table.

---

## Significant Figures

Source: `MOM_lab Uncertainty direct measurments (1).pdf` (pp. 37–38)

1. **Propagated/calculated uncertainties → always 2 significant figures.**
   - Exception: vendor-specified uncertainties → use vendor's implied sig figs.
2. **Reported values → round to one order of magnitude less than the uncertainty.**
   - Example: value = 2,343,673 Pa, uncertainty = ±5,600 Pa → report **2,343,700 ± 5,600 Pa**
   - The uncertainty is in the thousands; the value must be rounded to the hundreds place.
3. Never write more significant figures in a reported value than this rule allows — it misrepresents data quality and is a checkable grading item.
4. Apply these rules to every table, every in-text value, and every summary table entry in the uncertainty appendix.

---

## Statistical CI Rules (Quick Reference)

| Situation | Formula | Notes |
|-----------|---------|-------|
| N > 200 (e.g., DAQ voltage) | $U = 2\sigma$ | ≈95% CI for Gaussian data |
| N < 30 | $U = t \cdot (S_x/\sqrt{N})$ | Use t-table, df = N−1 |
| 30 ≤ N ≤ 200 | Collect more data | Do not approximate |

**t-values (95% CI, two-tailed):** N=2: 12.706 | N=3: 4.303 | N=4: 3.182 | N=5: 2.776 | N=6: 2.571 | N=10: 2.262 | N=30: 2.045 | N=∞: 1.96

---

## What Changed from the Initial Scaffold

| Was | Now | Why |
|-----|-----|-----|
| `article` class, 1-in margins | `IEEEtran` journal class | Matches course format; Index Terms = IEEE convention |
| `\tableofcontents` | Removed | IEEE papers have no TOC |
| `methods.tex` | `procedure.tex` | Course section is "Procedure" (II) |
| No Index Terms | `\begin{IEEEkeywords}` in `abstract.tex` | Required per PDF |
| No Appendices file | `appendices.tex` with `\appendices` + stub sections | Required post-matter |
| No References file | `references.tex` with empty `thebibliography` | Required post-matter |
| `geometry`, `setspace`, `parskip` | Removed | IEEEtran controls all layout |
