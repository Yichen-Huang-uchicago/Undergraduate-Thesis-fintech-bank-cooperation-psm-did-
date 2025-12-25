\
*============================================================*
* 00_master.do — one-click runner for the full workflow
*============================================================*
version 17.0
clear all
set more off

* Assumption: you run this from the project folder:
*   work_sample_fintech_psm_did/
*
* Example:
*   cd ".../work_sample_fintech_psm_did"
*   do code/00_master.do

do code/00_config.do
do code/01_preflight.do
do code/02_load_data.do
do code/03_prepare_panel.do

* Core outputs
do code/10_descriptives_and_corr.do
do code/04_psm_matching.do
do code/05_main_did.do
do code/06_mechanisms.do
do code/07_event_study.do

* Robustness
do code/08_robustness_subsample.do
do code/09_robustness_matching_1to1.do

di as result "Done. Check output/ for tables and figures."
