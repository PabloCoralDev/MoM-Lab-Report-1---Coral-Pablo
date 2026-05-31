# Uncertainty Calculations — Lab 1

All values used in `sections/appendix_uncertainty.tex`. Keep this for verification.

---

## Given / Instrument Inputs

| Symbol | Value | Uncertainty | Source |
|--------|-------|-------------|--------|
| t | 0.4 mm | ±0.015 mm | manufacturer |
| d | 0.03 mm | ±0.020 mm | manufacturer |
| GF | 2.0 | ±0.010 (0.50%) | manufacturer |
| gain | 900 | ±4.5 (0.50%) | manufacturer |
| C | 63 in = 1600.20 mm | — | measured |
| u_C | 1/2 × 1/8 in = 1/16 in = 1.5875 mm | rule of thumb | tailor's tape, smallest grad = 1/8 in |
| π | 3.141592653589793238 | exact (18 sf) | — |

---

## Derived Geometry

```
y = d + t/2 = 0.030 + 0.200 = 0.230 mm
```

**NOTE:** LabVIEW outputs imply y ≈ 0.2384 mm (ratio ~1.0365 vs our y).
This is a LabVIEW implementation detail; given d and t are used here per problem statement.

---

## Statistical Uncertainties (N = 2500, U = 2σ)

Worst-case (max) σ across 4 radius packets used for conservative bound.

| Channel | σ_loaded (max) | σ_tare | U_tared = 2√(σ²+σ_tare²) |
|---------|---------------|--------|--------------------------|
| V_g | 61 µV | 31 µV | 136.85 µV |
| V_amp | 14.251 mV | 6.815 mV | 31.593 mV |
| V_S | 143 µV | — | U_Vs = 2×143 = 286 µV |

Formula for tared: `U_ΔV = 2·√(σ_loaded² + σ_tare²)`

---

## Representative Mean Values (used for partial derivatives)

```
ΔVg_mean   = 1190.25 µV = 0.00119025 V
ΔVamp_mean = −1.12238 V
Vs_mean    = 2.498366 V
```

---

## RSS: u_y

```
u_y = √[(u_d)² + (u_t/2)²]
    = √[(0.020)² + (0.0075)²]  mm
    = √[0.000400 + 0.0000563]
    = 0.02136 mm
    → 2 sf: 0.021 mm
```

---

## RSS: u_eps_Vg   [eq:strain_vg:  eps = 4·ΔVg / (GF·Vs)]

Partial derivatives:
```
∂ε/∂(ΔVg) = 4/(GF·Vs) = 4/(2×2.498366) = 0.800523
∂ε/∂GF    = −4·ΔVg/(GF²·Vs) = −4.764×10⁻⁴
∂ε/∂Vs    = −4·ΔVg/(GF·Vs²) = −3.814×10⁻⁴
```

Terms:
```
term_ΔVg = 0.800523 × 136.85e-6 = 1.0955e-4
term_GF  = 4.764e-4  × 0.010    = 4.764e-6
term_Vs  = 3.814e-4  × 286e-6   = 1.091e-7
```

```
u_eps_Vg = √[(1.0955e-4)² + (4.764e-6)² + (1.091e-7)²]
         = 1.0966e-4
         → 2 sf: 1.10e-4
```

---

## RSS: u_eps_Vamp   [eq:strain_vamp:  eps = 4·ΔVamp / (GF·Vs·gain)]

Partial derivatives:
```
∂ε/∂(ΔVamp) = 4/(GF·Vs·gain) = 4/(2×2.498366×900) = 8.895×10⁻⁴
∂ε/∂GF      = −4·ΔVamp/(GF²·Vs·gain)  = +4.992×10⁻⁴  (ΔVamp < 0, so positive)
∂ε/∂Vs      = −4·ΔVamp/(GF·Vs²·gain)  = +3.996×10⁻⁴
∂ε/∂gain    = −4·ΔVamp/(GF·Vs·gain²)  = +1.109×10⁻⁶
```

Terms:
```
term_ΔVamp = 8.895e-4  × 31.593e-3 = 2.810e-5
term_GF    = 4.992e-4  × 0.010     = 4.992e-6
term_Vs    = 3.996e-4  × 286e-6    = 1.143e-7
term_gain  = 1.109e-6  × 4.5       = 4.992e-6
```

```
u_eps_Vamp = √[(2.810e-5)² + (4.992e-6)² + (1.143e-7)² + (4.992e-6)²]
           = 2.897e-5
           → 2 sf: 2.90e-5
```

---

## RSS: u_rho_Vg   [eq:strain_curvature:  ρ = y/ε]

```
eps_Vg = 4×1190.25e-6 / (2×2.498366) = 9.528×10⁻⁴

∂ρ/∂y   = 1/ε_Vg   = 1049.5
∂ρ/∂ε   = −y/ε²    = −253.3 m

term_y   = 1049.5 × 0.02136e-3 = 0.02242 m = 22.4 mm
term_eps = 253.3  × 1.10e-4    = 0.02786 m = 27.9 mm

u_rho_Vg = √[(22.4)² + (27.9)²] = 35.7 mm  → 2 sf: 35.7 mm
```

---

## RSS: u_rho_Vamp   [eq:strain_curvature:  ρ = y/ε]

```
eps_Vamp = 4×(−1.12238)/(2×2.498366×900) = −9.983×10⁻⁴

∂ρ/∂y   = 1/|ε_Vamp| = 1001.7
∂ρ/∂ε   = −y/ε²      = −230.8 m

term_y   = 1001.7 × 0.02136e-3 = 0.02140 m = 21.4 mm
term_eps = 230.8  × 2.90e-5    = 0.006693 m = 6.69 mm

u_rho_Vamp = √[(21.4)² + (6.69)²] = 22.4 mm  → 2 sf: 22.4 mm
```

---

## RSS: u_rho_circ   [eq:circ_radius:  ρ = C/(2π)]

```
∂ρ/∂C = 1/(2π) = 0.15915494...

u_rho_circ = 0.15915494 × 1.5875 mm = 0.2527 mm → 2 sf: 0.25 mm

rho_circ = 1600.20/(2π) = 254.680 mm
```

---

## Final Summary

| Variable | Value (mm) | U₉₅ (mm) | 95% CI |
|----------|------------|-----------|--------|
| ρ_Vg | 241.4 | 35.7 | ±35.7 mm |
| ρ_Vamp | 230.4 | 22.4 | ±22.4 mm |
| ρ_circ | 254.7 | 0.25 | ±0.25 mm |
| Reference (10 in) | 254.0 | — | — |

**Note:** ρ_Vg and ρ_Vamp computed from given d, t, and the raw voltage data.
LabVIEW-reported values (250.2 mm and 238.4 mm) differ by ~3.6% — consistent
with LabVIEW using a slightly different y value internally. The uncertainty
propagation here is based on the given d = 0.03 mm and t = 0.4 mm.
