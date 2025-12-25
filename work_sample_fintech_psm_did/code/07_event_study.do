\
*============================================================*
* 07_event_study.do — event study / parallel trends plot
*============================================================*
version 17.0
set more off

* Event time for treated banks
gen event_time = ${TIMEVAR} - ${TREATYEAR} if ${VAR_TREAT}==1

* Cap window to [-3, 2] as in thesis
replace event_time = -3 if event_time < -3 & ${VAR_TREAT}==1
replace event_time =  2 if event_time >  2 & ${VAR_TREAT}==1

* Create dummies for treated units only; omit -1 as baseline
foreach k in -3 -2 0 1 2 {
    local name = "D" + subinstr("`k'","-","m",.)
    gen `name' = (event_time==`k') if ${VAR_TREAT}==1
    replace `name' = 0 if missing(`name')
}

* Example plot for INC (edit outcome as needed)
reghdfe ${Y3} Dm3 Dm2 D0 D1 D2 ${X} [aw=_weight] if matched==1, ///
    absorb(${IDVAR} ${TIMEVAR}) vce(cluster ${IDVAR})
eststo es

coefplot es, keep(Dm3 Dm2 D0 D1 D2) vertical ///
    yline(0) xtitle("Event time (baseline = -1)") ///
    title("Event study: INC") ///
    xlabel(1 "-3" 2 "-2" 3 "0" 4 "1" 5 "2")

graph export "${DIR_FIGS}/event_study_inc.png", replace
