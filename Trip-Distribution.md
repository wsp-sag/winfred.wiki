
The WinFred model uses a destination choice framework for trip distribution.

![Trip distribution application.](images/io_distribution.png)

The model loops over trip purposes, so the `@PURP@` variable refers to any/all purposes.

**Inputs**

  - `OUTPUT/HH_PROD.DBF` Household trip productions by purpose.
  - `OUTPUT/se_classified_{year}{Alternative}.dbf` Socioeconomic data table with household classification.
  - `OUTPUT/@MCLS_MAT@_MCLS.MAT` Log sum matrix from mode choice model.
  - `OUTPUT/op_Hwyskim.MAT` and `OUTPUT\pk_Hwyskim.MAT` Peak and off-peak highway skims.
  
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

## Model Structure
The utility (`U_ij`) of choosing a trip attraction destination `j` for a trip
produced in zone `i` is a function of mode choice logsums, distance between zone
`i` and zone `j`, distance factors, and an indicator variable for intra-zonal
production-attraction (PA) pairs. This is expressed as:

![](images/d_utility.png)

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

| Variable            | HBW       | HBO       | HBSH      | NHB      |
|---------------------|-----------|-----------|-----------|----------|
| HH                  | 0         | 1.16571   | 0         | 0.566414 |
| OTH_EMP + OFF_EMP   | 0         | 0.806406  | 0         | 0.562614 |
| OFF_EMP             | 0.458594  | 0         | 0         | 0        |
| OTH_EMP             | 1.6827    | 0         | 0         | 0        |
| RET_EMP             | 0.608666  | 2.25512   | 3.81377   | 5.11899  |
| DISTCAP             | 22        | 22        | 22        | 22       |
| MC Logsum           | 0.5769    | 0.35      | 0.8       | 0.75     |
| Distance            | -0.4383   | -0.5788   | -0.3986   | 0.0978   |
| Distance squared    | 0.0137    | 0.0261    | 0.0166    | -0.0032  |
| Distance cubed      | -0.0002   | -0.0005   | -0.0004   | 0        |
| Log distance        | 0.7066    | -0.4212   | -0.9034   | -1.5665  |
| Intrazonal constant | -0.391821 | 0.342018  | -0.127644 | 2.00467  |
| 0-1 mile            | -0.64     | -3.062471 | -0.827009 | -2.63    |
| 1-2 mile            | -0.63     | -1.019556 | -0.798479 | 0        |
| 2-3 mile            | -0.55     | -0.555743 | 0.315899  | 0.42     |
| 3-4 mile            | -0.46     | -0.386087 | 0.103824  | 0.51     |
| 4-5 mile            | -0.45     | -0.1666   | 0.014796  | 0.63     |
| 5-6 mile            | -0.28     | 0.015199  | 0.273107  | 0.63     |
| 6-7 mile            | 0.05      | 0.07388   | 0.476122  | 0.54     |

The shadow price is calculated dynamically within the model, but there is a
template framework that the model uses at [`Params/HBW_shadowPrice.dbf`](https://github.com/pbsag/winfred/blob/master/Params/HBW_shadowPrice.dbf).
