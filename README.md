# FinTech Cooperation & Bank Outcomes (PSM–DID)

This repository contains the analysis pipeline for an empirical study on the impact of **FinTech cooperation** on bank outcomes using a **Propensity Score Matching + Difference-in-Differences (PSM–DID)** design (US listed banks, 2010–2022).

## Methods (high level)
- Treatment timing construction and DID interaction (`TREAT`, `TREATYEAR`, `AFTER`, `TREAT_AFTER`)
- Propensity score matching using pre-treatment covariates (comparability support)
- Two-way fixed effects DID (bank + year FE) with clustered standard errors
- Diagnostics and robustness checks; key outputs stored under `work_sample_fintech_psm_did/output/`

## Repository layout
- `docs/` — short notes + result writeups
- `python/` — optional helper scripts
- `work_sample_fintech_psm_did/`
  - `code/` — Stata `.do` files (entry point: `00_master.do`)
  - `data/` — local data folder (not tracked). Place `USA.dta` here.
  - `output/` — generated tables/figures

## Run (Stata)
1. Put the dataset at: `work_sample_fintech_psm_did/data/USA.dta`
2. In Stata, set working directory to: `work_sample_fintech_psm_did/`
3. Run: `do code/00_master.do`

Outputs will be written to:
- `work_sample_fintech_psm_did/output/tables/`
- `work_sample_fintech_psm_did/output/figures/`
