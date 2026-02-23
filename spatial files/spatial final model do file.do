*Spatial final do-file. Somansh Sarangi
*The data used is imported from QGIS outputs. 

cd "C:\Users\Somansh\Documents\Spatial Final"

rename Ward ward
rename tauvalues tau
rename logcount productivityproxy
rename amenitiescountinlog amenitiesproxy

gen alpha=0.05
gen beta=0.07
gen sigma=0.3

*Creating a proxy for producer market access 

*Ward level
gen prod_term_ward = productivityproxy^(sigma-1)
gen amen_term_ward = amenitiesproxy^(sigma-1)
gen tau_term  = tau^(1-sigma)

*labour term
gen expL=(alpha-beta)*(sigma-1)
gen L_term = Population^(expL)

gen PMAward = tau_term_ward * prod_term_ward * amen_term_ward*L_term

*District level
gen prod_term_dist = logproductivity^(sigma-1)
gen amen_term_dist = logamenities^(sigma-1)

gen PMAdist = tau_term* prod_term_dist * amen_term_dist*L_term


*Counterfactuals
*ward level
gen tauCF = tau*0.7
gen tau_termCF  = tauCF^(1-sigma)
gen PMAwardCF = tau_termCF* prod_term_ward * amen_term_ward*L_term

*district level
gen PMAdistCF = tau_termCF* prod_term_dist * amen_term_dist*L_term


*Reg outputs
reg PMAward tau amenitiescount productivityproxy

eststo m1

reg PMAdist tau logproductivity logamenities

eststo m2

reg PMAwardCF tauCF amenitiescount productivityproxy

eststo m3

reg PMAdistCF tauCF logproductivity logamenities

eststo m4

esttab m1 m2 m3 m4 using "spatialtable.rtf", ///
    keep(tau tauCF) ///
    coeflabels( ///
        tau       "Trade cost" ///
        tauCF     "Counterfactual Trade cost" ///
    ) ///
    b(%8.3f) se(%8.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    mtitles("Model 1" "Model 2" "CF Model 1" "CF Model 2") ///
    replace


