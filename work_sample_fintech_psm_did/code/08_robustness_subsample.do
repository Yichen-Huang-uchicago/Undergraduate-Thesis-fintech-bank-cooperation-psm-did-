\
*============================================================*
* 08_robustness_subsample.do — restrict to 2015–2022 (Table 9 style)
*============================================================*
version 17.0
set more off

eststo clear

foreach y in ${Y1} ${Y2} ${Y3} {
    reghdfe `y' ${VAR_DID} ${X} [aw=_weight] if matched==1 & ${TIMEVAR}>=2015, ///
        absorb(${IDVAR} ${TIMEVAR}) vce(cluster ${IDVAR})
    estadd local Year "YES"
    estadd local BankFE "YES"
    eststo r_`y'
}

esttab r_${Y1} r_${Y2} r_${Y3} using "${DIR_TABLES}/table9_subsample_2015_2022.rtf", replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    label title("Robustness: Subsample 2015–2022") ///
    stats(N r2 Year BankFE, labels("N" "R-squared" "Year FE" "Bank FE"))
