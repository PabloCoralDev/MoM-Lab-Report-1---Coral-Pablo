# EML 3301 — Grading Rubric Reference

Source: `Report Grading.pdf`

---

## How Grading Works

- 10 rubric lines, each with its own point weight.
- Each line is scored at one of 5 levels: **Fully Proficient → Proficient → Adequate → Developing → No Proficiency**.
- **Adequate = ~75%.** That is the "average expected response." Above average means hitting Proficient or Fully Proficient on the high-weight lines.
- Graders work from a TA worksheet: they mark individual expected items as present/missing/incorrect/incomplete. The worksheet calculates the level automatically — it is not subjective holistic scoring. **Every checkable item matters.**

---

## Rubric Lines (all 10, with weights)

### 1. Abstract / Index Terms — 4 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 4 |
| Proficient | 3.5 |
| Adequate | 2.75 |
| Developing | 1.75 |
| No Proficiency | 0.8 |

**What gets checked:**
- Abstract follows instructions (objective, methods, results, conclusion — all present).
- **Relative quantitative results are reported in the abstract.** This is the most common miss — do not write a qualitative-only abstract. Include actual numbers (e.g., estimated radius values, percent differences).
- Index terms: appropriate to the lab content, complete set, and **in alphabetical order**.
- Objective of the work is clear and correct.

**To reach Fully Proficient:** Abstract has quantitative results + hits all structural elements. Index terms are alpha-ordered, appropriate, and cover all major topics.

---

### 2. Introduction — 7 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 7 |
| Proficient | 6 |
| Adequate | 4.5 |
| Developing | 2 |
| No Proficiency | 1.4 |

**What gets checked:**
- Objective of the work is clear and correct (both objectives from the PDF).
- All background topics used in the report that may be unfamiliar to the reader are introduced. Missing background items are individual TA-checkable misses:
  - Digital DAQ: discrete in time and resolution
  - ADC resolution formula (quantitative — bit depth, sample window, volts-per-count)
  - Strain gauge operating principle
  - Wheatstone bridge → $V_g$
  - Amplifier → $V_\text{amp}$
  - Geometric relationship: strain → radius of curvature
  - Circumferential measurement → radius

**To reach Fully Proficient:** Every background topic is introduced, each explained to the point a reader unfamiliar with the lab could follow the rest of the report. Equations must be present and correct where the PDF says "be quantitative."

---

### 3. Procedure (P6.3) — 10 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 10 |
| Proficient-4 | 9 |
| Adequate-3 | 7.5 |
| Developing-2 | 5 |
| No Proficiency-1 | 2 |

**What gets checked:**
- In-lab procedure is in the Procedure section: logical sequence, no missing steps, no errors in sequence.
- Calculation procedures appear where they are introduced/applied (Introduction, Procedure, or Discussion — must be consistent):
  - Sample-window resolution calculation
  - Strain from $V_g$
  - Radius from $V_g$
  - Radius from $V_\text{amp}$
  - Radius from circumferential measurement
- Equipment is described with specs. **Figures are explicitly required here** — absence directly lowers the score.
- "Careful and efficient manner" = no redundant steps, correct order.

**TA-specific requirement — Input / Process / Output structure:**
Every algorithm step in the Procedure must be written with explicit **input → process → output** framing. This applies to:
- Each voltage measurement step (what goes in, what the DAQ does, what comes out)
- Strain calculation from $V_g$ and $V_\text{amp}$ (inputs: $\Delta V_g$, GF, $V_S$; process: quarter-bridge formula; output: $\varepsilon$)
- Radius calculation (input: $\varepsilon$, $y$; process: strain–curvature eq.; output: $\rho$)
- Storage/CSV step (input: computed values; process: append to array; output: CSV file)
- Any SEPARATE helper function must be explicitly mentioned by purpose

**TA-specific requirement — Flowchart placement:**
The algorithm flowchart belongs in the **Procedure section**, placed *after* all relevant equations have been presented. Equations must be introduced and explained first; the flowchart then serves as a visual summary. Do not place the flowchart in the Introduction.

**TA-specific requirement — Equation presentation order:**
- All variables must be defined in prose **before** the equation that uses them — not in a `\noindent` paragraph after.
- Introduce/reference the equation by number **before** it appears (e.g., "strain is computed using \cref{eq:strain_vg}:").
- Do not break a sentence mid-thought to insert an equation — the clause preceding the equation must be complete or clearly terminated.

**To reach Fully Proficient:** Every calculation has a defined procedure with input/process/output framing. In-lab steps are complete, logical, and sequenced correctly. At least one figure of the setup is present and captioned. Flowchart follows all equations.

---

### 4. Data Documentation / Results (P6.2) — 14 pts  ← HIGHEST CONTENT WEIGHT
| Level | Pts |
|-------|-----|
| Fully Proficient | 14 |
| Proficient-4 | 12.5 |
| Adequate-3 | 11 |
| Developing-2 | 6 |
| No Proficiency-1 | 2 |

**What gets checked:**
- All direct measurements are in the Results section.
- Some calculated values may also be here.
- **Every reported value has an uncertainty, unless explicitly directed not to.** Missing units or missing uncertainty on any value is a checkable miss.
- Intermediate steps are documented (not just final numbers).
- Part 1 table: sample window, resolution, $V_S$/$V_G$/$V_\text{amp}$ mean + std dev + 95% CI for each.
- Part 2: taring voltages, all three radius estimates with uncertainties.

**To reach Fully Proficient:** All data present, all values have proper units and uncertainties, intermediate documentation is clear. Nothing is missing.

---

### 5. Discussion / Interpret Data (P6.4) — 20 pts  ← HIGHEST OVERALL WEIGHT
| Level | Pts |
|-------|-----|
| Fully Proficient | 20 |
| Proficient-4 | 18 |
| Adequate-3 | 15 |
| Developing-2 | 8 |
| No Proficiency-1 | 3 |

**What gets checked:**
- Both required discussion topics addressed:
  1. Sample windows and ADC/DAQ performance — effect of window size on resolution and statistics, saturation explained.
  2. Footrest radius — uncertainty = random error (precision); taring reduces bias; remaining bias sources identified; true radius referenced to assess accuracy; all three estimates compared.
- Theory is correctly applied to data (not just described — actually used to explain what was observed).
- All reported values have uncertainties.
- Some discussion prompts that are actually requests for results or uncertainty values may also be answered here.

**To reach Fully Proficient:** Analyzes and interprets data carefully, applies appropriate theory, can relate data to underlying physics. No misinterpretations.

---

### 6. Uncertainty (PA.3) — 20 pts  ← TIED HIGHEST OVERALL WEIGHT
| Level | Pts |
|-------|-----|
| Fully Proficient | 20 |
| Proficient | 18 |
| Adequate | 15 |
| Developing | 11 |
| No Proficiency | 3 |

**What gets checked (all five items are individually checkable):**
1. Given (instrument/resolution) uncertainties listed with sources.
2. Statistically defined uncertainties with the process shown.
3. Symbolic Root-Sum-Square (RSS) propagation — written out symbolically before plugging in numbers.
4. Monte-Carlo propagation (if/when the function is not analytically differentiable).
5. All propagated uncertainties computed and reported.

**To reach Fully Proficient:** All five items present, correct, and clearly shown. Follow the Canvas "Uncertainty Appendix" PDF format exactly — it is the template the TAs use.

> **Lab 1 note on item 4 (Monte Carlo):** Monte Carlo is **NOT required for Lab 1**. All radius functions are analytically differentiable; RSS propagation covers everything. Monte Carlo applies in Labs 2 and 3 only. Do not drop points worrying about this item for Lab 1.

---

## Uncertainty Appendix — Lab 1 Exact Format Requirements

Source: `Uncertainty appendix.pdf`, `MOM_lab Uncertainty propagation (1).pdf`, `MOM_lab Uncertainty direct measurments (1).pdf`

The uncertainty appendix has **four mandatory components**, in this order:

### Component 1 — Table of Given / Instrument Uncertainties

Columns: `Name | Symbol | Uncertainty Value | Source`

**Lab 1 required entries (given/instrument — NOT statistically measured):**

| Quantity | Notes |
|----------|-------|
| Feeler gauge thickness $t$ | manufacturer-specified; use manufacturer's implied sig figs |
| Adhesive/backing thickness $d$ | manufacturer-specified |
| Gauge factor GF | from datasheet |
| Amplifier gain | from datasheet |
| $\pi$ | given constant — report **≥ 12 significant figures** |

for both GF and Amp gain, we have a given uncertainty of +-0.50%

**Uncertainty source rules:**
- Vendor-provided specs → use the vendor's implied precision (do not round to 2 sig figs).
- Analog scales (e.g., ruler, tape measure) → rule of thumb = **½ the smallest readable graduation**. This applies to the tape measure circumference reading.
- Dial calipers and micrometers → do **NOT** use the rule-of-thumb; use manufacturer specs instead.
- DAQ voltage channels ($V_g$, $V_\text{amp}$, $V_S$) → uncertainty is **statistical** (see Component 2).

### Component 2 — Table of Statistical Uncertainties

Columns: `Name | Symbol | N | Developed Uncertainty`

**Lab 1 directly measured quantities (statistically characterized):**
- Bridge differential voltage $V_g$
- Amplified bridge voltage $V_\text{amp}$
- Excitation voltage $V_S$
- Circumference $C$ (tape measure reading — **also** has an instrument/resolution uncertainty in Component 1)

**Statistical CI rules — which formula to use:**

| Sample size N | Rule | Formula |
|---------------|------|---------|
| N > 200 | Large-N Gaussian approx. | $U = 2\sigma$ (≈95% CI) |
| 30 ≤ N ≤ 200 | Borderline — take more data | — |
| N < 30 | t-distribution | $U = t \cdot (S_x / \sqrt{N})$ |

The DAQ sends 2,500 samples per 50 ms block → N = 2,500 >> 200 → **use U = 2×std dev** for voltage measurements.

**t-distribution table (95% CI, two-tailed, degrees of freedom = N−1):**

| N | t-value |
|---|---------|
| 2 | 12.706 |
| 3 | 4.303 |
| 4 | 3.182 |
| 5 | 2.776 |
| 6 | 2.571 |
| 10 | 2.262 |
| 30 | 2.045 |
| ∞ | 1.96 |

**Tared Vg specifics:**
- Tared reading: $\Delta V_g = V_g - V_{g,\text{tare}}$
- Uncertainty of the tared value: $\mu_{\Delta V_g} = \mu_{V_g}\sqrt{2}$ — valid **only if** $\mu_{V_g}$ is constant (i.e., std dev of loaded and tare measurements are the same). This assumption must be stated and justified.
- If std dev varies between readings: use unique std deviations for each reading; do **NOT** average them — select the largest.

### Component 3 — RSS Propagation Subsections

- One subsection per derived quantity that requires uncertainty propagation.
- Label each subsection: **"RSS propagation of (equation number)"** — e.g., "RSS propagation of (3)".
- Write the RSS formula **symbolically** first (partial derivatives fully expanded), then substitute numerical values.
- The RSS formula is: $U_r = \sqrt{\sum_i \left(\frac{\partial r}{\partial x_i} U_{x_i}\right)^2}$
- Symbolic expansion **is** expected in the appendix. Plugging numbers in without showing partial derivatives is incomplete.
- Monte Carlo: **not required for Lab 1** (all functions differentiable).

### Component 4 — Summary Table of All Propagated Uncertainties

Columns: `Variable | Fixed/Constant or Function of Value | Representative Uncertainty | Units`

- Every quantity whose uncertainty was propagated in Component 3 must appear here.
- "Fixed/Constant" = uncertainty does not depend on the measured value. "Function of value" = uncertainty scales with the measurement.
- Report a single representative uncertainty value (or expression if it is a function).

---

## Significant Figure Rules

Source: `MOM_lab Uncertainty direct measurments (1).pdf` (pp. 37–38)

1. **Calculated/propagated uncertainties → 2 significant figures.** Always. (Vendor-specified uncertainties: use the vendor's implied sig figs instead.)
2. **Measured/reported values → display no more figures than one order of magnitude less than the uncertainty.** Example: stress = 2,343,673 Pa, uncertainty = ±5,600 Pa → report as **2,343,700 ± 5,600 Pa** (round value to hundreds place because uncertainty is in the thousands).
3. Do not over-represent data quality with excessive sig figs. This is a direct grading checkable item in both Results and Uncertainty.
4. **Report format:** `xx.x ± x.x units (95% CI)` — include "95% CI" explicitly.

---

## Error Types

Source: `MOM_lab Uncertainty direct measurments (1).pdf`

| Type | Definition | How to handle |
|------|-----------|----------------|
| **Random error** | Scatter that changes each measurement | Quantify statistically; reduce by improving process |
| **Bias / Systematic error** | Constant offset that does not average out | Tare out whenever possible; identify remaining sources |

- **Accuracy** = closeness to the true value (affected by bias).
- **Precision** = repeatability (affected by random error).
- Uncertainty (developed via RSS) captures **random error / precision**. Taring eliminates bias, but any remaining bias sources must be identified and discussed.

---

### 7. Organization (P3.1) — 5 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 5 |
| Proficient-4 | 4 |
| Adequate-3 | 3 |
| Developing-2 | 2 |
| No Proficiency | 1 |

**What gets checked:** Organizational pattern matches the lab report template (section order, section presence, internal structure of each section). Pattern must be clearly and consistently observable.

**To reach Fully Proficient:** Template followed skillfully — organization makes the writing cohesive, not just structurally present.

---

### 8. Format (P3.2) — 5 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 5 |
| Proficient-4 | 4 |
| Adequate-3 | 3 |
| Developing-2 | 2 |
| No Proficiency | 1 |

**What gets checked:** Format matches the lab report template (IEEEtran journal style). Any deviations from the prescribed format are penalized.

**To reach Fully Proficient:** Conforms to prescribed format with zero issues.

---

### 9. Supporting Materials / Figures (P3.3) — 10 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 10 |
| Proficient-4 | 9 |
| Adequate-3 | 7.5 |
| Developing-2 | 5 |
| No Proficiency-1 | 2 |

**What gets checked:**
- Figures, tables, graphs, and diagrams are used (not absent).
- Every one is **labeled/captioned properly**.
- Every one is **referenced in the text** (cite it before or at the point it appears).
- They support the narrative — they explain, interpret, and assess information, not just decorate.

**To reach Fully Proficient:** All supporting materials referenced in text, captioned/labeled properly, and actively used to support specific points. Fully Proficient requires they also *make points* — not just illustrate.

---

### 10. Writing Effectiveness (P3.4) — 5 pts
| Level | Pts |
|-------|-----|
| Fully Proficient | 5 |
| Proficient-4 | 4 |
| Adequate-3 | 3 |
| Developing-2 | 2 |
| No Proficiency | 1 |

**What gets checked:** Formal writing style, appropriate for a technical/engineering audience, sufficiently engaging language.

**To reach Fully Proficient:** Writing is formal, precise, and engaging — reads like a professional technical paper.

---

## Point Total and Score Targets

| Rubric Line | Weight | Adequate score | Proficient score | Fully Proficient |
|-------------|--------|---------------|-----------------|-----------------|
| Abstract/Index Terms | 4 | 2.75 | 3.5 | 4 |
| Introduction | 7 | 4.5 | 6 | 7 |
| Procedure (P6.3) | 10 | 7.5 | 9 | 10 |
| Data/Results (P6.2) | 14 | 11 | 12.5 | 14 |
| Discussion (P6.4) | 20 | 15 | 18 | 20 |
| Uncertainty (PA.3) | 20 | 15 | 18 | 20 |
| Organization (P3.1) | 5 | 3 | 4 | 5 |
| Format (P3.2) | 5 | 3 | 4 | 5 |
| Supporting Materials (P3.3) | 10 | 7.5 | 9 | 10 |
| Writing (P3.4) | 5 | 3 | 4 | 5 |
| **TOTAL** | **100** | **~75** | **~88** | **100** |

---

## Strategic Notes for Above-Average Performance

- **Discussion (20 pts) and Uncertainty (20 pts) are each worth 20% of the grade.** These are where above-average scores are won or lost. Shallow discussion or incomplete uncertainty work drops both lines to Adequate or below.
- **Results (14 pts): missing uncertainty on any value is an automatic checkable miss.** Every number needs a `±`.
- **Abstract must have numbers.** Qualitative-only abstracts cannot reach Fully Proficient.
- **Index terms must be alphabetically ordered.** Easy full-credit point — don't lose it.
- **Figures in Procedure are required, not optional.** Absence is a direct scoring penalty.
- **Conciseness is graded.** A wordy report is capped at average. Target ≤3,500 words. 5–6 pages is the expected length.
- **Every figure/table must be referenced in the text before or at the point it appears.** Unreferenced figures score Adequate or below on P3.3.
- The grader uses a yes/no checklist per line — every individually checkable item that is missing or wrong costs points mechanically, not holistically.
