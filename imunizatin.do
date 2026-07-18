*DEP VARIBALE
rename h9 measles
rename h4 polio_1 
rename h6 polio_2
rename h8 polio_3
rename h2 bcg
rename h51 pentavalent_1
rename h52 pentavalent_2
rename h53 pentavalent_3
gen full_immun = .
replace full_immun = 1 if bcg==1 & polio_1==1 & polio_2==1 & polio_3==1 & pentavalent_1==1 & pentavalent_2==1 & pentavalent_3==1 & measles==1
replace full_immun = 0 if full_immun==.
label define fim_lbl 0 "Not fully immunized" 1 "Fully immunized"
label values full_immun fim_lbl

*INDEP VARIBALES
rename hc61 mother_edu
rename hv270 income
gen anc_util = .
replace anc_util = 0 if m14 == 0
replace anc_util = 2 if m14 >= 4 & m13 <= 3
replace anc_util = 1 if anc_util == . & m14 > 0
label define anc_lbl 0 "No ANC" 1 "Inadequate ANC" 2 "Adequate ANC"
label values anc_util anc_lbl
rename hv024 region
rename m15 Place_delivery
gen facility_delivery = .
replace facility_delivery = 0 if inlist(Place_delivery, 11, 12, 24)
replace facility_delivery = 1 if inlist(Place_delivery, 21, 22, 23, 31, 32)
label define fd_lbl 0 "Home delivery" 1 "Facility delivery"
label values facility_delivery fd_lbl
tab facility_delivery
tab facility_delivery full_immun, row

*check varibale 
tab full_immun,nolabel
tab mother_edu
label list HC61
drop if mother_edu==8
label list HV270
label list HV024

*Descriptive statistics
tab full_immun mother_edu, row
tab full_immun income, row
tab full_immun anc_util, row
tab full_immun region, row
tab full_immun facility_delivery, row

*Generate weight for reg
describe full_immun mother_edu income anc_util region facility_delivery v005
gen wt = v005/1000000
summarize wt

*First model -- Logistic reg  -- here it is treated as a norma sample data so false interpretation can happen
logit full_immun i.mother_edu i.income i.anc_util i.region i.facility_delivery [pw=wt], or

*Survey design – PDHS standard --- imp as it treats the dta as survey 
svyset v021 [pw=wt], strata(v022)
svy: logit full_immun i.mother_edu i.income i.anc_util i.region i.facility_delivery

*Dropping varibles
keep measles bcg polio_1 polio_2 polio_3 pentavalent_1 pentavalent_2 pentavalent_3 full_immun mother_edu income anc_util region Place_delivery facility_delivery

