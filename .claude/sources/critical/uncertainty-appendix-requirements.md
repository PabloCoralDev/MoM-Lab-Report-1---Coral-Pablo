# Uncertainty Appendix — Required Format (Lab 1)

Source: `.claude/sources/PDFs/Uncertainty appendix.pdf` (EML 3301C lecture, 14 slides).
This is the **authoritative checklist** for the Lab 1 uncertainty analysis appendix. The format
is **intentional and required** — it is the template the TAs grade against. Items repeated from
other report sections **must physically appear in the appendix** to be assessed.

> Note: Monte Carlo propagation is **NOT required for Lab 1** (later labs only). All Monte-Carlo
> items in the source PDF are intentionally omitted here.

---

## General rules (apply to the whole appendix)

1. An appendix documenting the uncertainty analysis is **required**.
2. **Every value used to perform any uncertainty propagation must be present in the appendix**
   (means, tares, evaluated ε, given constants, etc.) — even if also shown elsewhere.
3. All **equations** used in the uncertainty analysis must appear **in the report body**
   (introduction, procedure, or discussion — author's preference), with **all variables defined**
   and their **procedure of use detailed**. The appendix references those equation numbers.
4. **Units**: always include them, in every table and every evaluated quantity.
5. **Cite** sources as needed.
6. **Reporting rule (report body):** any value carrying uncertainty is reported as the **95%
   confidence interval** → `xx.x ± x.x units`.
7. **Significant figures** (per *MOM_lab Uncertainty direct measurements*, pp. 37–38):
   - Propagated/calculated uncertainties → **2 significant figures** (vendor-specified values keep
     the vendor's implied sig figs).
   - Reported values → rounded to **one order of magnitude below** the uncertainty.

---

## Lab 1 quantities

**Direct measurements** (measured with an instrument; include units):
- `Vamp` — amplified `Vg`
- `Vg` — Wheatstone bridge voltage, proportional to strain
- `Vs` — excitation voltage of the bridge
- `C` — circumference of the chair footrest

**Given values / inputs** (from problem statement / datasheets):
- `D` — effective thickness of glue + strain gauge (distance from top of feeler gauge to the
  center of the strain-sensing element)
- `T` — thickness of the feeler gauge
- `Gf` — gauge factor of the strain gauge
- `Gain` — amplification factor of the strain-gauge amplifier
- `π` — use the next significant figure, or **at least 12 significant figures**

---

## Component 1 — Table: Direct Measurements / Inputs with Uncertainties **Given / Instrument**

A table listing every direct measurement / input whose uncertainty is **given** or set by a
**rule of thumb**. Columns:

| Column | Content |
|--------|---------|
| Name | descriptive name of the quantity (use report nomenclature) |
| Symbol | the **uncertainty** symbol (e.g. `U_t`) |
| Uncertainty | numeric value **with units** |
| Source | where it comes from: rule of thumb (ROT), manufacturer (MFR), given |

Source guidance:
- Manufacturer / datasheet tolerance → use the vendor's implied sig figs (do not force to 2).
- Tape measure / analog ruler → rule of thumb: `½ × smallest readable graduation`.
- Dial calipers / micrometers → use manufacturer spec, **not** the rule of thumb.

---

## Component 2 — Table: Direct Measurements / Inputs with Uncertainties **from Statistics**

A table listing every measurement whose uncertainty is developed **statistically** (enough
measurement-to-measurement variation of the same state to warrant a statistical method). Columns:

| Column | Content |
|--------|---------|
| Name | quantity name (report nomenclature) |
| Symbol | the **uncertainty** symbol |
| N | number of values used in the statistical analysis |
| Developed uncertainty | the computed uncertainty **with units** |

Confidence-interval rule (and **note which** was used):
- **Low N** → Student's-T based confidence interval.
- **Large N** → approximate CI assuming an infinite data set (large-sample Gaussian, `U = 2σ`).

> Lab 1: each DAQ packet has N = 2500 (> 200) → large-sample, `U = 2σ`. State the method used to
> combine repeated packets into the developed uncertainty (see the project's settled method).

---

## Component 3 — RSS Propagation (one subsection per application)

The Monte-Carlo path is skipped for Lab 1. For **each application of the RSS**:

1. **Subheading**, labeled literally: **"RSS propagation of (equation number)"** — the number of
   the constituent equation being propagated.
2. **Symbolic application of the RSS** to that constituent equation, given a **new equation
   number**. General form:
   `U_f = sqrt( Σ_i ( ∂f/∂x_i · U_{x_i} )² )`
3. **Do NOT** expand each partial derivative symbolically in the appendix (or paper) — *unless*
   the expansion is needed to support a quantitative argument in the paper.
4. If evaluation detail is needed (e.g. to show each variable's relative contribution to the
   overall uncertainty), include **all evaluation information for that RSS application**.

> Lab 1 RSS applications (one subsection each): `eq:y` (offset y), `eq:strain_vg`, `eq:strain_vamp`,
> `eq:strain_curvature` (radius from strain — done for both Vg and Vamp), `eq:circ_radius`.

---

## Component 4 — Table: Summary of Propagated Uncertainties

A single table listing **all** propagated uncertainties. Columns:

| Column | Content |
|--------|---------|
| Variable | the variable whose uncertainty was propagated |
| Fixed / Function | whether the uncertainty is fixed/constant or a **function of the variable's value** |
| Representative uncertainty | a representative value (numeric, or expression if value-dependent) |
| Units | always |

(Source says "include both RSS and Monte Carlo" — for Lab 1, RSS only.)

---

## Checklist (what must be in the appendix to be graded)

- [ ] Component 1 table — given/instrument uncertainties (name, symbol, value, source, units)
- [ ] Component 2 table — statistical uncertainties (name, symbol, N, developed U, units) + method noted
- [ ] Component 3 — one "RSS propagation of (eq #)" subsection per constituent equation, each with a
      new symbolic RSS equation number
- [ ] Component 4 table — summary of all propagated uncertainties (variable, fixed/function, value, units)
- [ ] Every value used in any propagation appears in the appendix
- [ ] All uncertainty equations appear in the report body, variables defined
- [ ] Body values reported as `xx.x ± x.x units` (95% CI); sig figs per pp. 37–38
