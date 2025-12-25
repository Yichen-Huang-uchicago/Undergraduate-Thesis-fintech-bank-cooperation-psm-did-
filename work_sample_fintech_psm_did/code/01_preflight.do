\
*============================================================*
* 01_preflight.do — install required packages
*============================================================*
version 17.0
set more off

cap which reghdfe
if _rc ssc install reghdfe, replace

cap which ftools
if _rc ssc install ftools, replace

cap which psmatch2
if _rc ssc install psmatch2, replace

cap which esttab
if _rc ssc install estout, replace

cap which coefplot
if _rc ssc install coefplot, replace

cap which sum2docx
if _rc ssc install sum2docx, replace
