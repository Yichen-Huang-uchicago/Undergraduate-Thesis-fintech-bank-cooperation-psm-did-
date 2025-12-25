# Data dictionary
This dictionary follows the variable names referenced in the Stata pipeline (`work_sample_fintech_psm_did/code/00_config.do`).
If you run the code on a dataset with different column names, update the globals in `00_config.do`.

## Panel identifiers
| Variable | Description |
|---|---|
| `CITY` | Bank identifier (entity fixed effect). |
| `Year` | Calendar year (time fixed effect). |

## DID timing variables
| Variable | Description |
|---|---|
| `TREAT` | 1 if the bank is ever treated during the sample period. |
| `TREATYEAR` | First treatment year for treated banks. |
| `AFTER` | Post period indicator (typically based on `Year >= TREATYEAR` for treated banks). |
| `TREAT_AFTER` | DID interaction term (`TREAT × AFTER`), main coefficient of interest. |

## Outcomes
| Variable | Description |
|---|---|
| `ROA` | Profitability outcome (ROA). |
| `NLP` | Credit risk outcome (NLP / NPL proxy). |
| `INC` | Income outcome (INC). |

## Mechanism outcomes (optional)
| Variable | Description |
|---|---|
| `LOAN` | Mechanism outcome (loan-related measure). |
| `FEEINCOME` | Mechanism outcome (fee/commission income proxy). |

## Controls (X)
| Variable | Description |
|---|---|
| `lnASSET` | Control variable used in matching and DID regressions. |
| `LDR` | Control variable used in matching and DID regressions. |
| `EA` | Control variable used in matching and DID regressions. |
| `CAR` | Control variable used in matching and DID regressions. |

## Notes
- Inference is clustered at the bank level.
- Balance diagnostics and event-study outputs are saved under `work_sample_fintech_psm_did/output/`.
