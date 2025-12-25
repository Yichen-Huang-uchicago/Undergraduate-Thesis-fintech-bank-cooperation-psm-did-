cd E:\毕业论文
clear all
sysuse USA.dta,clear

twoway(scatter ROA TREAT_AFTER)(lfit ROA TREAT_AFTER)(qfit ROA TREAT_AFTER),ylabel(,nogrid)

*输出描述性统计表
ssc install sum2docx
sum2docx ROA NLP INC TOTALINTEREST LOAN lnASSET LDR EA CAR using sum.docx,replace stats(N mean sd min max median p25 p75 skewness kurtosis)

*检验是否存在多重共线性
sysuse USA.dta
reg ROA TREAT_AFTER AFTER lnASSET LDR EA CAR 
estat vif
correlate ROA TREAT_AFTER AFTER lnASSET LDR EA CAR

*检验是否存在多重共线性
sysuse USA.dta
reg NLP TREAT_AFTER AFTER lnASSET LDR EA CAR 
estat vif
correlate NLP TREAT_AFTER AFTER lnASSET LDR EA CAR

*检验是否存在多重共线性
sysuse USA.dta
reg INC TREAT_AFTER AFTER lnASSET LDR EA CAR 
estat vif
correlate INC TREAT_AFTER AFTER lnASSET LDR EA CAR

*进行异方差检验（White检验）
reg ROA TREAT_AFTER AFTER lnASSET LDR EA CAR
rvfplot,yline(0) 
estat imtest,white  //应采取异方差稳健标准误

//安装psm
ssc install psmatch2
//安装手动画图
ssc install coefplot

//ROA
*1:3近邻匹配
psmatch2 TREAT_AFTER lnASSET LDR EA CAR,outcome(ROA) logit neighbor(3) ties common ate

*平衡性检验（检验匹配后控制变量在两组间是否存在显著差异），差异不明显，说明匹配效果好
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace

*PSM DID
reghdfe ROA TREAT_AFTER lnASSET LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m1

//平行趋势检验
gen policy_ROA = Year - TREATYEAR
tab policy_ROA
replace policy_ROA = -3 if policy_ROA < -3
replace policy_ROA =2 if policy_ROA > 2

//生成年份虚拟变量与实验组虚拟变量的交互项
forvalues i = 3(-1)1{
gen pre_ROA_`i' = (policy_ROA == -`i' & TREAT == 1)
}
gen current_ROA = (policy_ROA == 0 & TREAT == 1)
forvalues j = 1(1)3{
gen post_ROA_`j' = (policy_ROA == `j' & TREAT == 1)
}

//在图中表示出基准期（pre_1）
reghdfe ROA pre_ROA_3 pre_ROA_2 current_ROA post_ROA_1 post_ROA_2 post_ROA_3 pre_ROA_1 AFTER SIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)

coefplot, baselevels vertical keep(pre_ROA* current_ROA post_ROA*) omitted order ( pre_ROA_3 pre_ROA_2 pre_ROA_1 current post_ROA_1 post_ROA_2 post_ROA_3 ) level(95) yline(0, lcolor(edkblue*0.8)) xline(3, lwidth(vthin) lpattern(dash) lcolor(teal)) ylabel(,labsize (*0.75)) xlabel(,labsize(*0.75)) ytitle("金融科技合作动态效序", size(sma11)) xtitle("合作吋点", size(smal1)) addplot(line @b @at) ciopts(lpattern(dash) recast(rcap) msize(medium)) msymbol(circle_hollow)

//LOAN
*1:3近邻匹配
psmatch2 TREAT_AFTER lnASSET LDR EA CAR,outcome(LOAN) logit neighbor(3) ties common ate

*平衡性检验（检验匹配后控制变量在两组间是否存在显著差异），差异不明显，说明匹配效果好
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace

*PSM DID
reghdfe LOAN TREAT_AFTER lnASSET LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m4

//平行趋势检验
gen policy_LOAN = Year - TREATYEAR
tab policy_LOAN
replace policy_LOAN = -3 if policy_LOAN < -3
replace policy_LOAN =2 if policy_LOAN > 2

//生成年份虚拟变量与实验组虚拟变量的交互项
forvalues i = 3(-1)1{
gen pre_LOAN_`i' = (policy_LOAN == -`i' & TREAT == 1)
}
gen current_LOAN = (policy_LOAN == 0 & TREAT == 1)
forvalues j = 1(1)3{
gen post_LOAN_`j' = (policy_LOAN == `j' & TREAT == 1)
}

//在图中表示出基准期（pre_1）
reghdfe LOAN pre_LOAN_3 pre_LOAN_2 current_LOAN post_LOAN_1 post_LOAN_2 post_LOAN_3 pre_LOAN_1 AFTER SIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)

coefplot, baselevels vertical keep(pre_LOAN* current_LOAN post_LOAN*) omitted order ( pre_LOAN_3 pre_LOAN_2 pre_LOAN_1 current post_LOAN_1 post_LOAN_2 post_LOAN_3 ) level(95) yline(0, lcolor(edkblue*0.8)) xline(3, lwidth(vthin) lpattern(dash) lcolor(teal)) ylabel(,labsize (*0.75)) xlabel(,labsize(*0.75)) ytitle("金融科技合作动态效序", size(sma11)) xtitle("合作吋点", size(smal1)) addplot(line @b @at) ciopts(lpattern(dash) recast(rcap) msize(medium)) msymbol(circle_hollow)

//TOTALINTEREST
*1:3近邻匹配
psmatch2 AFTER lnASSET LDR EA CAR,outcome(FEEINCOME) logit neighbor(3) ties common ate

*平衡性检验（检验匹配后控制变量在两组间是否存在显5著差异），差异不明显，说明匹配效果好
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace

*PSM DID
reghdfe FEEINCOME TREAT_AFTER lnASSET LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m5

//NLP
*1:3近邻匹配
psmatch2 TREAT_AFTER lnASSET LDR EA CAR,outcome(NLP) logit neighbor(3) ties common ate

*平衡性检验（检验匹配后控制变量在两组间是否存在显著差异），差异不明显，说明匹配效果好
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace

*PSM DID
reghdfe NLP TREAT_AFTER lnASSET LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m2

//平行趋势检验
gen policy_NLP = Year - TREATYEAR
tab policy_NLP
replace policy_NLP = -3 if policy_NLP < -3
replace policy_NLP = 2 if policy_NLP > 2

//生成年份虚拟变量与实验组虚拟变量的交互项
forvalues i = 3(-1)1{
gen pre_NLP_`i' = (policy_NLP == -`i' & TREAT == 1)
}
gen current_NLP = (policy_NLP == 0 & TREAT == 1)
forvalues j = 1(1)3{
gen post_NLP_`j' = (policy_NLP == `j' & TREAT == 1)
}

//在图中表示出基准期（pre_1）
reghdfe NLP pre_NLP_3 pre_NLP_2 current_NLP post_NLP_1 post_NLP_2 post_NLP_3 pre_NLP_1 AFTER SIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)

coefplot, baselevels vertical keep(pre_NLP_* current_NLP post_NLP_*) omitted order (pre_NLP_3 pre_NLP_2 pre_NLP_1 current_NLP post_NLP_1 post_NLP_2 post_NLP_3) level(95) yline(0, lcolor(edkblue*0.8)) xline(3, lwidth(vthin) lpattern(dash) lcolor(teal)) ylabel(,labsize (*0.75)) xlabel(,labsize(*0.75)) ytitle("金融科技合作动态效序", size(sma11)) xtitle("合作吋点", size(smal1)) addplot(line @b @at) ciopts(lpattern(dash) recast(rcap) msize(medium)) msymbol(circle_hollow)


//INC
*1:3近邻匹配
psmatch2 TREAT_AFTER lnASSET LDR EA CAR,outcome(INC) logit neighbor(3) ties common ate

*平衡性检验（检验匹配后控制变量在两组间是否存在显著差异），差异不明显，说明匹配效果好
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace

*PSM DID
reghdfe INC TREAT_AFTER lnASSET LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m3

//平行趋势检验
gen policy_INC = Year - TREATYEAR
tab policy_INC
replace policy_INC = -3 if policy_INC < -3
replace policy_INC =2 if policy_INC > 2

//生成年份虚拟变量与实验组虚拟变量的交互项
forvalues i = 3(-1)1{
gen pre_INC_`i' = (policy_INC == -`i' & TREAT == 1)
}
gen current_INC = (policy_INC == 0 & TREAT == 1)
forvalues j = 1(1)2{
gen post_INC_`j' = (policy_INC == `j' & TREAT == 1)
}

//在图中表示出基准期（pre_1）
reghdfe INC pre_INC_3 pre_INC_2 current_INC post_INC_1 post_INC_2 pre_INC_1 AFTER SIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)

coefplot, baselevels vertical keep(pre_INC_* current_INC post_INC_*) omitted order (pre_INC_3 pre_INC_2 pre_INC_1 current_INC post_INC_1 post_INC_2 ) level(70) yline(0, lcolor(edkblue*0.8)) xline(3, lwidth(vthin) lpattern(dash) lcolor(teal)) ylabel(,labsize (*0.75)) xlabel(,labsize(*0.75)) ytitle("金融科技合作动态效序", size(sma11)) xtitle("合作吋点", size(smal1)) addplot(line @b @at) ciopts(lpattern(dash) recast(rcap) msize(medium)) msymbol(circle_hollow)

//输出结果
esttab m1 m2 m3 using 回归结果.rtf, b(%12.3f) se(%12.3f) nogap s(N r2 Year CITY) star(* 0.1 ** 0.05 *** 0.01)

//针对遗漏变量：加入城市与年份的交互固定效应

//剔除合作前资产收益率后10%的银行

//改变样本区间
preserve
keep if Year>2014
save "E:\毕业论文\mini.dta",replace

sysuse mini.dta

//ROA
*1:3近邻匹配
psmatch2 AFTER lnSIZE LDR EA CAR,outcome(ROA) logit neighbor(3) ties common ate
*PSM DID
reghdfe ROA TREAT_AFTER AFTER lnSIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m4

//NLP
*1:3近邻匹配
psmatch2 AFTER lnSIZE LDR EA CAR,outcome(NLP) logit neighbor(3) ties common ate
*PSM DID
reghdfe NLP TREAT_AFTER AFTER lnSIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m5

//INC
*1:3近邻匹配
psmatch2 AFTER lnSIZE LDR EA CAR,outcome(INC) logit neighbor(3) ties common ate
*PSM DID
reghdfe INC TREAT_AFTER AFTER lnSIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m6

//输出结果
esttab m4 m5 m6 using 改变样本区间至2014以后回归结果.rtf, b(%12.3f) se(%12.3f) nogap s(N r2 Year CITY) star(* 0.1 ** 0.05 *** 0.01)


restore

//改变样本匹配方式
//ROA
*1:1近邻匹配
psmatch2 AFTER lnSIZE LDR EA CAR,outcome(ROA) logit neighbor(1) ties common ate
*平衡性检验
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace
*PSM DID
reghdfe ROA TREAT_AFTER AFTER lnSIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m7

//NLP
*1:1近邻匹配
psmatch2 AFTER lnSIZE LDR EA CAR,outcome(NLP) logit neighbor(1) ties common ate
*平衡性检验
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace
*PSM DID
reghdfe NLP TREAT_AFTER AFTER SIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m8

//INC
*1:1近邻匹配
psmatch2 AFTER lnSIZE LDR EA CAR,outcome(INC) logit neighbor(1) ties common ate
*平衡性检验
pstest, both graph saving(balancing_assumption,replace)
*平衡性检验画图
graph export "balancing_assumption.emf", replace
*PSM DID
reghdfe INC TREAT_AFTER AFTER lnSIZE LDR EA CAR, absorb(CITY Year) cluster(CITY)
estadd local Year "YES"
estadd local CITY "YES"
est store m9

//输出结果
esttab m7 m8 m9 using 近邻匹配回归结果.rtf, b(%12.3f) se(%12.3f) nogap s(N r2 Year CITY) star(* 0.1 ** 0.05 *** 0.01)


//稳健性检验
logit ROA TREAT_AFTER AFTER lnSIZE LDR EA CAR
logit NLP TREAT_AFTER AFTER lnSIZE LDR EA CAR
logit INC TREAT_AFTER AFTER lnSIZE LDR EA CAR
