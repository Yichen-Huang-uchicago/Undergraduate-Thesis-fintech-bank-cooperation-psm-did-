\
*============================================================*
* 04_psm_matching.do — PSM (1:4 NN with replacement) + weights
*============================================================*
version 17.0
set more off

* Baseline year for matching (edit if needed)
local baseline_year = 2015

preserve
keep if ${TIMEVAR}==`baseline_year'
keep ${IDVAR} ${VAR_TREAT} ${X}
drop if missing(${VAR_TREAT} ${X})

* PSM: nearest neighbor 1:4 with replacement (ties/common)
psmatch2 ${VAR_TREAT} ${X}, logit neighbor(4) ties common

* Balance diagnostics (graph)
pstest ${X}, both graph saving("${DIR_FIGS}/psm_balance", replace)
cap graph export "${DIR_FIGS}/psm_balance.png", replace

keep ${IDVAR} _weight _pscore
tempfile w
save `w', replace
restore

merge m:1 ${IDVAR} using `w', keep(master match) nogenerate
gen matched = (_weight<. & _weight>0)

di as result "Matching complete. Weight variable: _weight. Matched sample indicator: matched"
