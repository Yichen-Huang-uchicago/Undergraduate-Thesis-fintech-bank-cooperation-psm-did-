\
*============================================================*
* 00_config.do — paths + key variable names
*============================================================*
version 17.0
set more off

* Project root = current working directory (expect work_sample_fintech_psm_did/)
global PROJECT_ROOT "`c(pwd)'"

global DIR_CODE    "${PROJECT_ROOT}/code"
global DIR_DATA    "${PROJECT_ROOT}/data"
global DIR_OUTPUT  "${PROJECT_ROOT}/output"
global DIR_TABLES  "${DIR_OUTPUT}/tables"
global DIR_FIGS    "${DIR_OUTPUT}/figures"

cap mkdir "${DIR_OUTPUT}"
cap mkdir "${DIR_TABLES}"
cap mkdir "${DIR_FIGS}"

* Dataset
global DATA_FILE "${DIR_DATA}/USA.dta"

* Key panel identifiers (edit if your variables differ)
global IDVAR   "CITY"
global TIMEVAR "Year"

* Treatment timing variable (first treatment year for treated banks)
global TREATYEAR "TREATYEAR"

* Core variables
global VAR_TREAT "TREAT"
global VAR_AFTER "AFTER"
global VAR_DID   "TREAT_AFTER"

* Outcomes
global Y1 "ROA"
global Y2 "NLP"
global Y3 "INC"

* Mechanisms
global Y4 "LOAN"
global Y5 "FEEINCOME"

* Controls
global X "lnASSET LDR EA CAR"
