Spatial Economics
Monsoon 2025
Professor Priyam Verma
Somansh, Yaajushi and Akriti

Navigating the QGIS Files:
Two QGIS project files are provided: one corresponding to the ward-wise analysis and the other to the district-level analysis. All spatial layers required to run the projects are included in the accompanying zip folder, along with two Excel files containing the raw numerical data used in the analysis.
The formulas used to compute τ (transport cost), productivity, and amenities are stored directly within the attribute tables of the relevant layers (τ, count, and amenities). Intermediate layers, including buffer layers, spatially joined layers, land-use layers, and least-cost path outputs, are also included to ensure transparency and reproducibility of the analysis.
All paths within the QGIS project are set to relative paths. Due to the number of spatial layers involved (over 25 files in total), the zip file is relatively large. In case of any issues while opening the project files or loading layers, please let us know. Spatial data sources include administrative boundaries and OpenStreetMap-derived layers processed locally. We used The Open Street Map shapefiles of the western zone for finding buildings, industrial areas and road networks. We also used India State, District and Ward wise boundaries for the distinctions. 
Shapefiles from:
https://github.com/datta07/INDIAN-SHAPEFILES/tree/master
https://download.geofabrik.de/asia/india.html
Population estimates for both ward-wise and district-level analyses are based on the 2011 Census of India
Navigating the Stata codes:
For generating results, I used two datasets generated from OpenStreetMap data and computed PMA using a proxy with just these variables. The STATA dofile gives the commands used to generate a different tau and fundamentals variables for districts and wards, and then the counterfactual cases for both levels of aggregation. I then ran a regression for these 4 cases which is presented as our results.
