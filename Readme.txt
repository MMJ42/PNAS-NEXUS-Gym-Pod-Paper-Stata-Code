/***************************************************************************************************/

/* REPLICATION FILES FOR                                                           */

Mingjie Ma, Siliang (Jack) Tong, Yixing Chen, Kimhuat Goh 2025. 
"The public health impact of private fitness expansion"

/***************************************************************************************************/

/******************************************************************************/

/* DATA FILE - VARIABLES DESCRIPTION                                          */

All the datasets are .dta format and in the ./data directory.
The detailed Readme file describing the information of the dataset.

/******************************************************************************/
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


Table 1. Effect of Gym Pod access on health care utilization
VisitRate: The number of doctor visits per capita per month—in subzone i at month t.
GymPod: GymPod is equal to 1 after the Gym Pod opens a gym facility in subzone i at month t and 0 otherwise.
treatorcontrol: treatorcontrol = 1 if treatment group; treatorcontrol = 0 if control group.
subzone_code_numeric: Subzone code.
year_month_numeric: Year month.


Table 2. Heterogeneous effects of Gym Pod access across disease categories
VisitRate_mental: The number of doctor visits for "Mental and behavioural disorders" per capita per month—in subzone i at month t.
VisitRate_circulatory: The number of doctor visits for "Diseases of the circulatory system" per capita per month—in subzone i at month t.
VisitRate_endocrine: The number of doctor visits for "Endocrine, nutritional and metabolic diseases" per capita per month—in subzone i at month t.
VisitRate_musculoskeletal: The number of doctor visits for "Diseases of the musculoskeletal system and connective tissue" per capita per month—in subzone i at month t.
VisitRate_respiratory: The number of doctor visits for "Diseases of the respiratory system" per capita per month—in subzone i at month t.


Table 3. Heterogeneous effects of Gym Pod access across specific diseases
VisitRate_mood: The number of doctor visits for "Mood [affective] disorders" per capita per month—in subzone i at month t.
VisitRate_obesity: The number of doctor visits for "Obesity" per capita per month—in subzone i at month t. 
VisitRate_diabetes: The number of doctor visits for "Type 2 diabetes mellitus" per capita per month—in subzone i at month t. 
VisitRate_hypertension: The number of doctor visits for "Essential (primary) hypertension" per capita per month—in subzone i at month t.  
VisitRate_ischemic: The number of doctor visits for "Ischaemic heart diseases" per capita per month—in subzone i at month t.  
VisitRate_fatigue: The number of doctor visits for "Malaise and fatigue" per capita per month—in subzone i at month t.  
VisitRate_sleep: The number of doctor visits for "Sleep disorders" per capita per month—in subzone i at month t.  


/******************************************************************************/

/* DATA FILE – EXEUCTION AND NOTES                                            */

/******************************************************************************/
The GymPod_replication_code.do includes all the stata code required for replicating all the empirical tables in the main paper.
The code first loads the packages required and then replicate the results following the order of the paper. 












