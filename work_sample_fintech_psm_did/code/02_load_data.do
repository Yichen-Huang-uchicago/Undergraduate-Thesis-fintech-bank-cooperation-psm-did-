\
*============================================================*
* 02_load_data.do — load dataset and basic checks
*============================================================*
version 17.0
set more off

capture confirm file "${DATA_FILE}"
if _rc {
    di as error "Dataset not found: ${DATA_FILE}"
    di as error "Put USA.dta into: ${DIR_DATA}"
    exit 601
}

use "${DATA_FILE}", clear

* Basic checks
foreach v in ${IDVAR} ${TIMEVAR} ${Y1} ${Y2} ${Y3} ${VAR_TREAT} ${TREATYEAR} {
    cap confirm variable `v'
    if _rc {
        di as error "Missing required variable: `v'"
        exit 198
    }
}
