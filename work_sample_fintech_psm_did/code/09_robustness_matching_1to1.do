\
*============================================================*
* 09_robustness_matching_1to1.do — alternative matching (1:1)
*============================================================*
version 17.0
set more off

local baseline_year = 2015

preserve
keep if ${TIMEVAR}==`baseline_year'
keep ${IDVAR} ${VAR_TREAT} ${X}
drop if missing(${VAR_TREAT} ${X})

psmatch2 ${VAR_TREAT} ${X}, logit neighbor(1) ties common
keep ${IDVAR} _weight _pscore
tempfile w1
save `w1', replace
restore

drop _weight _pscore matched
merge m:1 ${IDVAR} using `w1', keep(master match) nogenerate
gen matched = (_weight<. & _weight>0)

* Run main DID on 1:1 matched sample
eststo clear
foreach y in ${Y1} ${Y2} ${Y3} {
    reghdfe `y' ${VAR_DID} ${X} [aw=_weight] if matched==1, ///
        absorb(${IDVAR} ${TIMEVAR}) vce(cluster ${IDVAR})
    eststo a_`y'
}

esttab a_${Y1} a_${Y2} a_${Y3} using "${DIR_TABLES}/robustness_psm_1to1.rtf", replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    label title("Robustness: Alternative matching (1:1)")
