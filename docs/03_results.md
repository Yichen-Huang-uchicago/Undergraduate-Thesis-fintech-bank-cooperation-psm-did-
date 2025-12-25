# Results (tables and figures)

This page lists exported tables/figures produced by the Stata pipeline, with a short note on how each output fits into a standard DID workflow.

Outputs are located under:

- Tables: `work_sample_fintech_psm_did/output/tables/`

- Figures: `work_sample_fintech_psm_did/output/figures/`


---

## Tables

### `table2_descriptive_stats.docx`

**Interpretation:** Descriptive statistics summarize the sample and help verify variable scales before estimating TWFE DID models.

### `table7_baseline_results.rtf`

**Interpretation:** The DID coefficient on `TREAT_AFTER` summarizes the average post-treatment effect after accounting for bank and year fixed effects.

### `table9_subsample_2014plus.rtf`

**Interpretation:** Alternative sample windows serve as robustness checks for the stability of the DID estimate.


---

## Figures

### `balance_inc.png`

**Interpretation:** Balance diagnostics assess whether matching improves comparability of treated and control groups prior to DID estimation.

### `balance_nlp.png`

**Interpretation:** Balance diagnostics assess whether matching improves comparability of treated and control groups prior to DID estimation.

### `balance_roa.png`

**Interpretation:** Balance diagnostics assess whether matching improves comparability of treated and control groups prior to DID estimation.

### `vif_inc.png`

**Interpretation:** VIF results are a multicollinearity check for control variables used in the DID specification.

### `vif_nlp.png`

**Interpretation:** VIF results are a multicollinearity check for control variables used in the DID specification.

### `vif_roa.png`

**Interpretation:** VIF results are a multicollinearity check for control variables used in the DID specification.
