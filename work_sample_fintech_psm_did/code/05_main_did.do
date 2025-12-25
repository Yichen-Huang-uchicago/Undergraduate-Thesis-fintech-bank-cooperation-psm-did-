\
*============================================================*
* 05_main_did.do — main DID (Table 7 style)
*============================================================*
version 17.0
set more off

* Require matching weights
cap confirm variable _weight
if _rc {
    di as error "Run 04_psm_matching.do first (weights not found)."
    exit 198
}

eststo clear

foreach y in ${Y1} ${Y2} ${Y3} {
    reghdfe `y' ${VAR_DID} ${X} [aw=_weight] if matched==1, ///
        absorb(${IDVAR} ${TIMEVAR}) vce(cluster ${IDVAR})
    estadd local Year "YES"
    estadd local BankFE "YES"
    eststo m_`y'
}

esttab m_${Y1} m_${Y2} m_${Y3} using "${DIR_TABLES}/table7_main_did.rtf", replace ///
    se star(* 0.1 ** 0.05 *** 0.01) ///
    label title("Main PSM-DID results") ///
    stats(N r2 Year BankFE, labels("N" "R-squared" "Year FE" "Bank FE"))

