\
*============================================================*
* 10_descriptives_and_corr.do — descriptive stats + correlations + VIF
*============================================================*
version 17.0
set more off

* Descriptive statistics (export to docx via sum2docx)
cap noisily sum2docx ${Y1} ${Y2} ${Y3} ${Y4} ${Y5} ${X}, ///
    replace stats(N mean sd min max median p25 p75 skewness kurtosis) ///
    title("Descriptive statistics")

* Move output if created in cwd
cap confirm file "sum2docx.docx"
if !_rc {
    copy "sum2docx.docx" "${DIR_TABLES}/table2_descriptives.docx", replace
    erase "sum2docx.docx"
}

* VIF (example on ROA)
reg ${Y1} ${VAR_DID} ${VAR_AFTER} ${X}
estat vif

* Correlations
corr ${Y1} ${VAR_DID} ${X}
corr ${Y2} ${VAR_DID} ${X}
corr ${Y3} ${VAR_DID} ${X}
