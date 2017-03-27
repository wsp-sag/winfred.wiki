
The WinFred model uses a destination choice framework for trip distribution.

![Trip distribution application.](images/io_distribution.png)

The model loops over trip purposes.

**Inputs**

  - `OUTPUT/HH_PROD.DBF` Household trip productions by purpose.
  - `OUTPUT/se_classified_{year}{Alternative}.dbf` Socioeconomic data table with household classification.
  - `OUTPUT/op_Hwyskim.MAT` and `OUTPUT\pk_Hwyskim.MAT` Peak and off-peak highway skims.
  - `OUTPUT/@PURP@_MCLS.MAT` Log sum matrix from mode choice model.

**Parameters**

  - [`Params/DESTCHOICE_PARAMETERS.DBF`](https://github.com/pbsag/winfred/blob/master/Params/DESTCHOICE_PARAMETERS.DBF) Destination choice model parameters.

**Outputs**

    - `OUTPUT/Dest_@PURP@.MAT` Production-attraction matrix by purpose.

A destination choice model is a logit model that allows for the
consideration of a greater number of independent variables for estimating trip
distribution, including the logsum quantities output from the mode choice model.
The inclusion of the logsum variable makes the distribution of trips sensitive
to transit, unlike the gravity model. This greater sensitivity improves the
resulting trip tables and overall model performance.  

> Because the mode choice model logsum is not available the first time the
destination choice model runs, the free-flow time is used initially. This is resolved in subsequent iterations through [model feedback](Feedback).

The destination choice model uses estimated trip productions from the trip
production model, and predicts the probability of a traveler choosing any given
zone as the trip attraction end of a trip. The destination choice model is
applied for four trip purposes:

  -	Home-based work (HBW)  
  -	Home-based other (HBO)
  -	Home-based shop (HBSH)  
  -	Non-home-based (NHB)

Due to limitations in survey data sample size the non-home-based work (NHBW) and
non-home-based other (NHBO) were combined into one NHB trip purpose.  

The destination choice formulation is not used to distribute home-based K-12
school (HBSC) trips; instead, a traditional gravity model formulation is used
with destinations controlled to student school enrollment by TAZ.

The destination choice formulation is not used to distribute home-based university (HBU) trips – all the university trips are attracted to the university TAZ.

## Model Structure
The utility (`U_ij`) of choosing a trip attraction destination `j` for a trip
produced in zone `i` is a function of mode choice logsums, distance between zone
`i` and zone `j`, distance factors, and an indicator variable for intra-zonal
production-attraction (PA) pairs. This is expressed as:

![Mode choice utility equation](images/d_utility.png)

where `d` is the coefficient for distance factor. During the calibration of the
WinFred model it was found that seven distance bin constants were needed to best
capture the observed trip length distribution for the region. Other distance
terms such as distance squared or distance cubed enter the utility equation in
exactly the same way as the distance term. For brevity those terms are not shown
in the utility equations above. Also, note that the beta coefficients are unique
to each trip purpose.

Once the utility for each PA pair is obtained from the utility equation above,
they are used to construct the probability using a multinomial logit model
(MNL).

The HBW purpose is constrained so that worker production and employee attraction
match at the attraction zone. This means that after the location probabilities
are calculated based on the utility functions, a shadow price is added to the
utility of each destination with the objective of matching a pre-specified
number of trip attractions to the zone.

### Model coefficients

The calibrated destination choice model parameters are found in [`Params/DESTCHOICE_PARAMETERS.DBF`](https://github.com/pbsag/winfred/blob/master/Params/DESTCHOICE_PARAMETERS.DBF), and are reproduced in the table below.

| Variable            | HBW    | HBO    | HBSH   | NHB    |
|---------------------|--------|--------|--------|--------|
| HH                  |  0.0000|  1.3941|  0.0000|  0.5334|
| OTH_EMP + OFF_EMP   |  0.0000|  1.2089|  0.0000|  0.5506|
| OFF_EMP             |  0.6234|  0.0000|  0.0000|  0.0000|
| OTH_EMP             |  2.1624|  0.0000|  0.0000|  0.0000|
| RET_EMP             |  0.7426|  1.3634|  4.0957|  5.0981|
| DISTCAP             | 22.0000| 22.0000| 22.0000| 24.0000|
| MC Logsum           |  0.5769|  0.9000|  0.7200|  0.6300|
| Distance            | -0.3800| -0.3560| -0.3986| -0.3190|
| Distance squared    |  0.0157|  0.0110|  0.0165|  0.0045|
| Distance cubed      | -0.0002| -0.0002| -0.0008| -0.0008|
| Log distance        |  0.0000|  0.0000|  0.0000|  0.0000|
| Intrazonal constant |  0.3943|  0.9530|  0.8619|  0.8520|
| 0-1 mile            | -0.0250| -1.4198| -0.2025|  0.0500|
| 1-2 mile            | -0.1580| -0.2239|  0.1551|  0.3891|
| 2-3 mile            |  0.0670|  0.0080|  0.1719|  0.2620|
| 3-4 mile            | -0.0540| -0.1559| -0.0837|  0.0600|
| 4-5 mile            |  0.0724|  0.1734|  0.1537|  0.0500|
| 5-6 mile            | -0.0340|  0.1851| -0.1015|  0.0500|
| 6-7 mile            |  0.0000|  0.5111|  0.0000|  0.1562|
| HOS_SG              |  3.1000|  4.9500|  0.0000|  5.3200|
| RET_SG              |  1.8910|  3.3000|  7.8000|  7.7000|
| COL_SG              |  6.2000|  0.0000|  0.0000|  0.0000|

The shadow price is calculated dynamically within the model, but there is a
template framework that the model uses at [`Params/HBW_shadowPrice.dbf`](https://github.com/pbsag/winfred/blob/master/Params/HBW_shadowPrice.dbf).
