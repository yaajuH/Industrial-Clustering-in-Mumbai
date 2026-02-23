Research Question
How does proximity to Mumbai Port affect industrial location patterns, and what are the implications of improved port connectivity?
Overview
This project examines the spatial relationship between industrial clustering and port access in Mumbai using GIS-based network analysis and a quantitative spatial general equilibrium (GE) framework. We measure trade costs via least cost path analysis on Mumbai's road network and quantify how agglomeration economies and transport costs jointly shape industrial location.
Data

Road network: OpenStreetMap road data for Mumbai, clipped to the study region
Industrial land use: OSM industrial land use polygons (gis_osm_landuse_a_free_1), filtered to industrial areas only
Administrative boundaries: 3 districts (Mumbai City, Mumbai Suburban, Thane), covering 24 wards
Port location: Mumbai Port (Mazgaon/Wadala), coordinates: 18.9388°N, 72.8354°E
Ward-level variables (24 observations):

Population
Transport costs (τ): range 1.14 (Ward A, closest) to 4.77 (Ward R North, farthest)
Agglomeration count and productivity: A = ln(agglomeration + 1)
Amenities count and index: u = ln(amenities + 1), normalized to 1 for the GE model



Methodology
1. Spatial Analysis (QGIS)

Mapped Mumbai's road and industrial network using QGIS with EPSG:3857 projection
Created industrial centroids from OSM land use polygons
Computed least cost paths from Mumbai Port to each industrial centroid along the road network
Generated distance bands and kernel density heatmaps to visualize clustering patterns
Calculated ward-level transport costs (τ) from network distances using an exponential iceberg cost function

2. Variable Construction
VariableDefinitionSourceτ (trade cost)Iceberg transport cost from least cost path distanceQGIS network analysisA (productivity)ln(industrial agglomeration count + 1)OSM industrial land useu (amenities)Normalized to 1OSM amenities data
3. Spatial General Equilibrium Model
Applied a quantitative spatial GE model following the course framework with parameters:

σ = 3.5 (elasticity of substitution)
α = 0.05 (agglomeration parameter)
β = 0 (labor supply elasticity)

Solved the equilibrium system (price index and labor demand equations) iteratively to obtain the baseline distribution of economic activity across wards.
4. Counterfactual Analysis
Simulated a reduction in trade costs (τ) to evaluate how improved port connectivity would redistribute industrial activity across Mumbai's wards.
Key Findings

Transport costs show a clear south-to-north gradient from the port (τ = 1.14 near the port to 4.77 in the northern wards)
Some wards (S, T) exhibit high industrial clustering despite high transport costs, suggesting strong agglomeration economies that overcome distance
The GE model indicates that agglomeration forces dominate pure port-proximity effects in shaping Mumbai's industrial geography

Tools

QGIS: Spatial data processing, network analysis, least cost paths, visualization
MATLAB/Python: GE model calibration and counterfactual simulations

References

Redding, S. & Venables, A. (2004). Economic geography and international inequality. Journal of International Economics.
Donaldson, D. (2018). Railroads of the Raj: Estimating the impact of transportation infrastructure. American Economic Review.
