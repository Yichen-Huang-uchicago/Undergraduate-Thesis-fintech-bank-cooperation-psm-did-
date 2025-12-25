# Project overview

**Topic:** Bank–FinTech cooperation and bank outcomes (US listed banks, 2010–2022)  
**Design:** PSM-DID + TWFE DID (bank and year fixed effects)

## Question
Does cooperation between banks and technology firms change bank performance and risk outcomes?

Primary outcomes used in the analysis:
- **ROA** (profitability)
- **NLP** (credit risk proxy)
- **INC** (operating income proxy)

## Data
The analysis uses a bank–year panel (2010–2022). Treatment timing is defined by the first observed cooperation year for treated banks.

The raw dataset is not included in the public repository. To reproduce results locally, place `USA.dta` in:
- `work_sample_fintech_psm_did/data/USA.dta`

## Identification and estimation
1. Construct DID timing variables: `TREAT`, `TREATYEAR`, `AFTER`, `TREAT_AFTER`.
2. Use propensity score matching (pre-treatment covariates) to improve comparability and report balance diagnostics.
3. Estimate TWFE DID with bank and year fixed effects; cluster standard errors at the bank level.
4. Report event-study coefficients around the treatment year to assess parallel trends.
5. Run robustness checks (sample windows and matching specs).

## Reproduction
From Stata:
```stata
cd "path/to/work_sample_fintech_psm_did"
do code/00_master.do
```

Tables and figures are exported to `work_sample_fintech_psm_did/output/`.
