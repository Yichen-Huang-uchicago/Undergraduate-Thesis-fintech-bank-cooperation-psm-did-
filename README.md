 # FinTech Cooperation & Bank Outcomes — PSM-DID Project

This repository contains my empirical project on the impact of **FinTech cooperation** on bank outcomes using a **Propensity Score Matching + Difference-in-Differences (PSM-DID)** design (US listed banks, 2010–2022).

> **Note on language**  
> Some materials were originally written during my undergraduate thesis work.  
> For sharing, key documentation is in **English**, while a small portion of comments/notes may remain in Chinese to preserve the original workflow context.

---

## 📂 Structure
- `docs/` — short project notes and result writeups (tables/figures references, identification notes).
- `python/` — optional Python utilities (e.g., quick DID checks / helper scripts).
- `work_sample_fintech_psm_did/`
  - `code/` — Stata `.do` files (main pipeline).
  - `data/` — **data folder (not tracked by git)**. Place your dataset here.
  - `output/`
    - `tables/` — regression tables (RTF/CSV as exported).
    - `figures/` — balance plots / diagnostics figures (PNG).

---

## 🔁 Reproducibility
This project is designed to be reproducible **without uploading the raw data**.

**Data requirement**
- Place the dataset here (local only):
  - `work_sample_fintech_psm_did/data/USA.dta`

**How to run (Stata)**
1. Set working directory to:
   - `.../work_sample_fintech_psm_did/`
2. Run:
   - `do code/00_master.do`

Outputs will be saved to:
- `work_sample_fintech_psm_did/output/tables/`
- `work_sample_fintech_psm_did/output/figures/`

---

## Outputs
Final tables and figures are organized under:
- `work_sample_fintech_psm_did/output/tables/`
- `work_sample_fintech_psm_did/output/figures/`

They include (examples):
- Covariate balance checks after matching (PSM balance plots)
- Main TWFE DID regression results (clustered SE)
- Robustness checks (alternative sample windows / specifications)

---

## Purpose
Estimate the causal effect of **FinTech cooperation** on bank performance and risk using a **PSM-DID** framework.

**Core identification components**
- Treatment timing construction (`TREAT`, `TREATYEAR`, `AFTER`, `TREAT_AFTER`)
- Matching (PSM) on pre-treatment bank characteristics to improve comparability
- Two-way fixed effects DID (bank + year FE) with clustered standard errors
- Diagnostic checks (balance / trend-related checks) and robustness exercises

---

## Author
Yichen Huang

