\
*============================================================*
* 06_mechanisms.do — mechanisms: LOAN and FEEINCOME (Table 8 style)
*============================================================*
version 17.0
set more off

eststo clear

foreach y in ${Y4} ${Y5} {
    reghdfe `y' ${VAR_DID} ${X} [aw=_weight] if matched==1, ///
        absorb(${IDVAR} ${TIMEVAR}) vce(cluster ${IDVAR})
    estadd local Year "YES"
    estadd local BankFE "YES"
    eststo m_`y'
}

esttab m_${Y4} m_${Y5} using "${DIR_TABLES}/table8_mechanisms.rtf", replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    label title("Mechanisms (PSM-DID)") ///
    stats(N r2 Year BankFE, labels("N" "R-squared" "Year FE" "Bank FE"))
