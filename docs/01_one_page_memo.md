# One-page memo

**Project:** FinTech Cooperation and Bank Outcomes (US Listed Banks, 2010–2022)  
**Core method:** **Two-way fixed effects DID** (bank + year FE), with **clustered standard errors**  
**Workflow:** PSM → DID → event study (parallel trends) → robustness checks  
**Tools:** Stata (`reghdfe`, `psmatch2`, `esttab`, `coefplot`)

## Identification and estimation
This project demonstrates my ability to execute a full DID workflow as a research assistant: defining treatment timing, constructing a clean panel, estimating TWFE DID with clustered inference, diagnosing identification assumptions (balance + parallel trends via event study), and conducting robustness checks (alternative windows and matching specifications).

## Research question
Does cooperation between US listed banks and technology firms affect (i) profitability, (ii) credit risk, and (iii) operating income?

## Data
Panel of US listed banks (2010–2022). Treatment timing is based on partnership announcements and hand-collected cooperation records; financial variables are merged from commercial databases.

## Empirical strategy (DID checklist)
1) **Construct treatment timing** (`TREAT`, `TREATYEAR`) and post indicator (`AFTER`), then create `TREAT_AFTER`.  
2) **Improve comparability** using PSM on pre-treatment covariates (size, LDR, EA, CAR).  
3) Run **TWFE DID**: bank FE + year FE; **cluster SE at the bank level**.  
4) Diagnose identification: balance diagnostics and **event-study** style parallel-trends check.  
5) Robustness: alternative sample window and alternative matching ratio.

## Headline findings (from thesis)
- ROA: no statistically significant effect post-cooperation.
- NLP: increases (higher credit risk).
- INC: increases (higher operating income).
- Mechanism: fee/commission income increases post-cooperation.
- Robustness: results are stable under alternative windows and matching specifications.

## Reproducibility
Run `work_sample_fintech_psm_did/code/00_master.do`.  
All tables/figures are written to `work_sample_fintech_psm_did/output/`.
