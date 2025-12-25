# Methods notes (PSM + DID)

This work sample implements the thesis design in a **reproducible** way.

## Matching
Default implementation uses a *baseline year* (2015) snapshot to compute propensity scores and construct matching weights:
- Treatment: `TREAT` (bank ever cooperated in sample period)
- Covariates: `lnASSET`, `LDR`, `EA`, `CAR`
- Matching: nearest-neighbor, 1:4, with replacement

If your data uses different variable names, edit them in `code/00_config.do`.

## DID / fixed effects
We use `reghdfe` with bank and year fixed effects:

- `absorb(CITY Year)` (adjust `CITY` if your bank identifier is named differently)
- `vce(cluster CITY)` by default

## Event study
We create event-time indicators from `Year - TREATYEAR` and estimate dynamic effects with an omitted baseline period.

