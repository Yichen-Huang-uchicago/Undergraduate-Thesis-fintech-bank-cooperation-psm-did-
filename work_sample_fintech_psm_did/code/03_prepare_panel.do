\
*============================================================*
* 03_prepare_panel.do — create AFTER and TREAT_AFTER if needed
*============================================================*
version 17.0
set more off

* Create AFTER (post period indicator)
cap confirm variable ${VAR_AFTER}
if _rc {
    gen ${VAR_AFTER} = .
    replace ${VAR_AFTER} = (${TIMEVAR} >= ${TREATYEAR}) if ${VAR_TREAT}==1
    replace ${VAR_AFTER} = 0 if ${VAR_TREAT}==0
}

* Create interaction
cap confirm variable ${VAR_DID}
if _rc {
    gen ${VAR_DID} = ${VAR_TREAT} * ${VAR_AFTER}
}

* Declare panel
xtset ${IDVAR} ${TIMEVAR}
