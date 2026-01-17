clear all

/*
Package installation
*/
ssc install ftools, replace
ssc install ivreg2, replace
ssc install reghdfe, replace
ssc install estout, replace

/*
Data
*/
use data/GymPodData.dta


/*
Subzone Level Control
(1) Demographic_Controls
pop_age_20_24_ratio: The ratio of people aged 20 to 24.
pop_age_25_29_ratio: The ratio of people aged 25 to 29.
pop_age_30_34_ratio: The ratio of people aged 30 to 34.
pop_age_35_39_ratio: The ratio of people aged 35 to 39.
pop_age_40_44_ratio: The ratio of people aged 40 to 44.
pop_age_45_49_ratio: The ratio of people aged 45 to 49.
pop_age_50_54_ratio: The ratio of people aged 50 to 54. 
pop_age_55_59_ratio: The ratio of people aged 55 to 59.
pop_population_density: The population density.
male_ratio: The ratio of males.
(2) Environment_Controls
total_residential_area_ratio: The area of residential space per capita.
total_commercial_area_ratio: The area of commercial space per capita.
total_business_area_ratio: The area of business space per capita.
total_recreational_area_ratio: The area of recreational space per capita.
total_parks_area_ratio: The area of parks space per capita.
total_park_area_ratio: The area of park space per capita.
hdb_pp_total_dwelling_units_r: Dwelling units per capita.
carpark_sum_avail_ratio: The number of available carpark lots per capita.
carpark_capacity_ratio: Carpark capacity per capita.
(3) Transportation_Controls
bus_stop_count_ratio: The number of stops for buses per capita.
train_stop_count_ratio: The number of stops for trains per capita. 
(4) Economic_Controls
pop_indv_income_mean: The average of the individual income.
(5) COVID-19_Controls
covid_case: The number of confirmed COVID-19 cases reported in subzone i during month t.
lock_down: A binary indicator equal to 1 for months when Singapore's circuit breaker restrictions were in effect and 0 otherwise.
phase_1_2: A binary indicator equal to 1 during Phase One or Phase Two of Singapore's post-lockdown reopening period and 0 otherwise.
*/
global Demographic_Controls "pop_age_20_24_ratio pop_age_25_29_ratio pop_age_30_34_ratio pop_age_35_39_ratio pop_age_40_44_ratio pop_age_45_49_ratio pop_age_50_54_ratio pop_age_55_59_ratio pop_population_density male_ratio"
global Environment_Controls "total_residential_area_ratio total_commercial_area_ratio total_business_area_ratio total_recreational_area_ratio total_parks_area_ratio total_park_area_ratio hdb_pp_total_dwelling_units_r carpark_sum_avail_ratio carpark_capacity_ratio"
global Transportation_Controls "bus_stop_count_ratio train_stop_count_ratio"
global Economic_Controls "pop_indv_income_mean"
global COVID_19_Controls "covid_case lock_down phase_1_2"


/*
Table 1. Effect of Gym Pod access on health care utilization
VisitRate: The number of doctor visits per capita per month—in subzone i at month t.
GymPod: GymPod is equal to 1 after the Gym Pod opens a gym facility in subzone i at month t and 0 otherwise.
treatorcontrol: treatorcontrol = 1 if treatment group; treatorcontrol = 0 if control group.
subzone_code_numeric: Subzone code.
year_month_numeric: Year month.
*/
quietly reghdfe VisitRate i.GymPod##i.treatorcontrol, absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store m1_main_effect
quietly reghdfe VisitRate i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store m2_main_effect
esttab m1_main_effect m2_main_effect ,replace b(%6.4f) se(%6.4f) ar2(4) star(* 0.05 ** 0.01 *** 0.001) keep(1.GymPod)


/*
Table 2. Heterogeneous effects of Gym Pod access across disease categories
VisitRate_mental: The number of doctor visits for "Mental and behavioural disorders" per capita per month—in subzone i at month t.
VisitRate_circulatory: The number of doctor visits for "Diseases of the circulatory system" per capita per month—in subzone i at month t.
VisitRate_endocrine: The number of doctor visits for "Endocrine, nutritional and metabolic diseases" per capita per month—in subzone i at month t.
VisitRate_musculoskeletal: The number of doctor visits for "Diseases of the musculoskeletal system and connective tissue" per capita per month—in subzone i at month t.
VisitRate_respiratory: The number of doctor visits for "Diseases of the respiratory system" per capita per month—in subzone i at month t.
*/
quietly reghdfe VisitRate_mental i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store mental_tw_reg
quietly reghdfe VisitRate_circulatory i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store circulatory_tw_reg
quietly reghdfe VisitRate_endocrine i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store endocrine_tw_reg
quietly reghdfe VisitRate_musculoskeletal i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store musculoskeletal_tw_reg
quietly reghdfe VisitRate_respiratory i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store respiratory_tw_reg
esttab mental_tw_reg circulatory_tw_reg endocrine_tw_reg musculoskeletal_tw_reg respiratory_tw_reg ,replace b(%6.4f) se(%6.4f) ar2(4) star(* 0.05 ** 0.01 *** 0.001) keep(1.GymPod)


/*
Table 3. Heterogeneous effects of Gym Pod access across specific diseases
VisitRate_mood: The number of doctor visits for "Mood [affective] disorders" per capita per month—in subzone i at month t.
VisitRate_obesity: The number of doctor visits for "Obesity" per capita per month—in subzone i at month t. 
VisitRate_diabetes: The number of doctor visits for "Type 2 diabetes mellitus" per capita per month—in subzone i at month t. 
VisitRate_hypertension: The number of doctor visits for "Essential (primary) hypertension" per capita per month—in subzone i at month t.  
VisitRate_ischemic: The number of doctor visits for "Ischaemic heart diseases" per capita per month—in subzone i at month t.  
VisitRate_fatigue: The number of doctor visits for "Malaise and fatigue" per capita per month—in subzone i at month t.  
VisitRate_sleep: The number of doctor visits for "Sleep disorders" per capita per month—in subzone i at month t.  
*/
quietly reghdfe VisitRate_mood i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store mood_tw_reg
quietly reghdfe VisitRate_obesity i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store obesity_tw_reg
quietly reghdfe VisitRate_diabetes i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store diabetes_tw_reg
quietly reghdfe VisitRate_hypertension i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store hypertension_tw_reg
quietly reghdfe VisitRate_ischemic i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store ischemic_tw_reg
quietly reghdfe VisitRate_fatigue i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store fatigue_tw_reg
quietly reghdfe VisitRate_sleep i.GymPod##i.treatorcontrol $Demographic_Controls $Environment_Controls $Transportation_Controls $Economic_Controls $COVID_19_Controls , absorb(subzone_code_numeric year_month_numeric) vce(robust)
est store sleep_tw_reg
esttab mood_tw_reg obesity_tw_reg diabetes_tw_reg hypertension_tw_reg ischemic_tw_reg fatigue_tw_reg sleep_tw_reg, replace b(%6.4f) se(%6.4f) ar2(4) star(* 0.05 ** 0.01 *** 0.001) keep(1.GymPod)

