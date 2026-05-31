# Claude Context — EML 3301 Lab 1 Report

> Read this fully before touching any file. This is your briefing.

---

## What This Project Is

An IEEE-format lab report for EML 3301 (Mechanics of Materials) at UF. The experiment measured the radius of curvature of a circular ring footrest (RFR) on a Turnstone TS31202B stool using two methods:
1. **Strain gauge** — a 120 Ω strain gauge bonded to a 0.4 mm feeler gauge (together: the SMD), wired through a Wheatstone bridge (SGA) and amplifier, read by the OOTB SADI DAQ over USB (virtual COM port). Produces two radius estimates: one from the direct bridge voltage $V_g$, one from the amplified voltage $V_\text{amp}$.
2. **Circumferential measurement** — flexible tape measure around the RFR outer surface.

The manufacturer lists the RFR diameter as 20 in → reference radius = 10 in.

---

## File Structure

```
Lab 1/
├── main.tex                  ← root document, \input all sections
├── sections/
│   ├── abstract.tex          ← stub (write last)
│   ├── introduction.tex      ← COMPLETE
│   ├── procedure.tex         ← COMPLETE
│   ├── results.tex           ← COMPLETE (some placeholders remain)
│   ├── discussion.tex        ← stub
│   ├── conclusion.tex        ← stub
│   ├── appendices.tex        ← stub (uncertainty appendix required)
│   └── references.tex        ← stub
├── figures/                  ← Figure 1–6 referenced in sections
├── .claude/sources/          ← grading rubric, formatting notes, TA notes
└── Claude Memory/            ← this folder
```

---

## Document Class & Packages

```latex
\documentclass[journal]{IEEEtran}
```

Key packages already in `main.tex`:
- `amsmath, amssymb` — math
- `booktabs` — table rules (`\toprule`, `\midrule`, `\bottomrule`)
- `tabularx` — flexible-width tables
- `siunitx` — all units via `\SI{}{}`, uncertainties via `\SI[separate-uncertainty]{val +- unc}{\unit}`
- `hyperref` + `cleveref` — cross-references via `\cref{}` / `\Cref{}`
- `float` — `[H]` figure/table placement
- `microtype` — microtypography
- `etoolbox` — used for heading spacing patch

Heading spacing is patched in `main.tex` preamble via `\@startsection` overrides for `\section`, `\subsection`, `\subsubsection`. **Do not add `titlesec`** — it conflicts with IEEEtran.

---

## Formatting Rules (Non-Negotiable)

### Spacing
- **No blank lines between `\subsection*`, `\subsubsection*`, prose, equations, or figures.** A blank line = new paragraph = giant gap in IEEEtran. Only the comment header line at the top of each file is allowed as whitespace.
- **No `\noindent` after equations.** It creates a paragraph break and a gap. Just continue the sentence directly after `\end{equation}`.

### Equations
- **No punctuation inside equation environments** — no trailing commas or periods.
- Variables must be defined in prose **before** the equation.
- Reference the equation by number **before** it appears: "...is given by \cref{eq:foo}:" then the equation block.
- Do not break a sentence mid-clause to insert an equation.

### Tables
- Caption goes **above** the table.
- `booktabs` only — no vertical lines.
- Double top rule: `\toprule` `\toprule` (two consecutive).
- Single-column tables: use `\resizebox{\columnwidth}{!}{%  \begin{tabular}...\end{tabular}}` for wide tables.
- Wide tables that need both columns: `\begin{table*}[tp]` with plain `\begin{tabular}`.
- `S[]` columns from `siunitx` for numeric data alignment.

### Figures
- Caption goes **below** the figure.
- Every figure and table must have `\label` and be cited in the text before it appears.
- Use `[H]` for single-column figures in-flow. Use `[tp]` for `figure*` (two-column).

### Values & Sig Figs
- Every reported value needs a `±` uncertainty and `(95% CI)` label. No exceptions.
- Propagated uncertainties: **2 significant figures**.
- Reported values: round to one order of magnitude less than the uncertainty.
- Format: `xx.x ± x.x units (95% CI)`.

### Style
- No bullet lists anywhere in the report body.
- No `\noindent`.
- No periods or commas inside `\begin{equation}...\end{equation}`.
- Wordiness is penalized — 3,500 word limit, 5–6 pages expected.
- Abstract: no citations, no figures, no equations, must include actual numbers.
- Index terms: 4–6 lowercase, comma-separated, alphabetical order.

---

## Data (Already in results.tex)

### Part 1 — Sample Window Exploration (all windows ±V)
| Window (V) | Resolution (V) | V̄_S | σ_VS | V̄_g | σ_Vg | V̄_amp | σ_Vamp |
|---|---|---|---|---|---|---|---|
| ±0.64 | 0.000078 | 0.639922 | 0 | −0.000022 | 0.000039 | 0.013131 | 0.003988 |
| ±1.28 | 0.000156 | 1.279844 | 0 | 0.000002 | 0.000019 | 0.015637 | 0.003919 |
| ±2.56 | 0.000313 | 2.498343 | 0.000150 | −0.000001 | 0.000014 | 0.002071 | 0.004440 |
| ±5.12 | 0.000625 | 2.497546 | 0.000308 | −0.000016 | 0.000097 | 0.006528 | 0.003900 |
| ±10.24 | 0.001250 | 2.496278 | 0.000519 | 0 | 0 | 0.003569 | 0.003634 |

**Saturation note:** At ±0.64 V and ±1.28 V, **V_S is saturated** (σ=0, value pegged at window ceiling). The 3.3 V excitation exceeds the window range and clips at the ADC rail. NOT V_amp — V_S. ±2.56 V was selected for Part 2.

Resolution formula: `(2 × window) / 2^14` — 14-bit ADC.

### Part 2 — Tare (row 1) and Radius Measurements (rows 2–5)
| V̄_S | σ_VS | V̄_g | σ_Vg | V̄_amp | σ_Vamp |
|---|---|---|---|---|---|
| 2.498374 | 0.000137 | −0.000008 | 0.000031 | −0.001150 | 0.006815 | ← **TARE** |
| 2.498370 | 0.000143 | 0.001183 | 0.000058 | −1.12386 | 0.009282 |
| 2.498371 | 0.000138 | 0.001184 | 0.000060 | −1.12263 | 0.014247 |
| 2.498361 | 0.000143 | 0.001177 | 0.000059 | −1.12380 | 0.014251 |
| 2.498360 | 0.000143 | 0.001185 | 0.000061 | −1.12383 | 0.014245 |

**Radius results (absolute values):**
- |ρ_Vg| mean ≈ 250.2 mm (readings: 250.024, 249.809, 251.297, 249.632)
- |ρ_Vamp| mean ≈ 238.4 mm (readings: 238.374, 238.633, 238.386, 238.380)
- ρ_circ: **PLACEHOLDER** — circumference C not yet provided by user

### Given Uncertainties
| Parameter | Value | Uncertainty | Type |
|---|---|---|---|
| t (feeler gauge thickness) | 0.4 mm | ±0.015 mm absolute | manufacturer |
| d (adhesive thickness) | 0.03 mm | ±0.02 mm absolute | manufacturer |
| GF | 2.0 | ±0.50% relative | manufacturer |
| Gain | 900 | ±0.50% relative | manufacturer |
| Flexible tape | — | ±0.5 mm absolute | ½ smallest division |
| π | — | ≥12 significant figures required | given constant |

---

## What Is Complete vs. Pending

### Complete
- `introduction.tex` — all content, equations, figures referenced
- `procedure.tex` — all content, equations, flowchart referenced
- `results.tex` — all tables built with real data; placeholders only for circumference and RSS uncertainties

### Pending (needs user input or calculation)
- **Circumference C** — user has not provided tape measure reading; currently `\SI{0.000}{\mm}` placeholder in results.tex
- **RSS uncertainties** for ρ_Vg and ρ_Vamp — needs uncertainty appendix RSS derivation first
- **abstract.tex** — write last, must include quantitative radius values and uncertainties
- **discussion.tex** — two required topics: (1) sample window / ADC performance + saturation, (2) radius estimates comparison + accuracy vs. 10 in reference
- **conclusion.tex** — brief, no new data
- **appendices.tex** — uncertainty appendix required, follow 4-component format exactly
- **references.tex** — needs real citations
- **Index terms** — must be alphabetical, 4–6 lowercase terms

---

## Grading Priorities (Where Points Are Won/Lost)

| Section | Weight | Key risk |
|---|---|---|
| Discussion | 20 pts | Must interpret data, not just describe it |
| Uncertainty appendix | 20 pts | Must follow 4-component format exactly |
| Results | 14 pts | Every value needs ± and units |
| Procedure | 10 pts | Input→process→output for every algorithm step |
| Supporting materials | 10 pts | Every figure/table cited in text |
| Introduction | 7 pts | All background topics covered quantitatively |

---

## Key TA Corrections Already Applied
- No baud rate mentioned anywhere (SADI uses USB/virtual COM, baud irrelevant)
- No punctuation inside equations
- No blank lines between heading/prose/equation/figure blocks
- No `\noindent` anywhere
- Saturation correctly attributed to V_S (not V_amp)
- Absolute value notation on radius columns (data has negative signs from sign convention)
- `\@startsection` overrides in main.tex preamble for tight heading spacing
- `table*[tp]` for wide Part 1 table; `[H]` + `\resizebox` for single-column tables
