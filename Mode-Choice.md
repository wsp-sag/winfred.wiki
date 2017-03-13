The WinFred contains a nested logit choice model for trips to choose the most likely mode for their trips. This model takes place in two steps:

  1. The mode choice logsum application calculates choice probabilities based on travel time and costs between zones.
  2. The mode choice model application applies these probabilities to convert trips by purpose into trips by purpose and mode.


![Mode choice logsum calculator application.](images/io_mclogsum.png)
![Mode choice model application.](images/io_modechoice.png)

**Inputs**

  - [`Input/TrnWalkPercent.dbf`](https://github.com/pbsag/winfred/blob/master/Base/Input/TrnWalkPercent.dbf) Zonal walk percent and parking cost parameters.
  - `OUTPUT/@hwySkim@` Travel time matrix. In the initial run this is the free-flow travel time. [Feedback](Feedback) runs will use congested skims.
  - `OUTPUT/Dest_@PURP@.MAT` Production-attraction matrix by purpose.

**Parameters**

  - [`Params/mc/`](https://github.com/pbsag/winfred/blob/master/Params/mc) calibrated and asserted mode choice coefficients.

**Outputs**

  - `OUTPUT/@PURP@_MCTRIPS.MAT` Production-attraction matrix by purpose and mode.
  - Network with area types, free-flow speeds, and capacities.
  - `OUTPUT/@MCLS_MAT@_MCLS.MAT` Log sum matrix from mode choice model.


The nesting structure is defined as:

  ![WinFred nested logit structure](images/mc_structure.png)

In logit models, the probability of selecting an alternative `i` is a function of the
utility of `i` - `U_i` - compared against the utility of all possible
alternatives. A full treatment of logit models is available from [Train
(2009)](http://eml.berkeley.edu/books/choice2nd/Ch03_p34-75.pdf). Nesting allows
the model to appropriately handle tradeoffs between modes that have strong
similarities. For the purposes of this guide, it is sufficient to explain that
the utility utility expression for each available mode is specified as a linear
function which incorporates a range of variable types, including time, cost,
locational measures, and the socio-economic characteristics of the traveler.

![Model choice utility equation](images/m_utility.png)

Where:

  - `U_i`	is the utility for mode `i`
  - `B_0`	is a constant specific to mode `i` that captures the overall effect of any significant variables that are missing or unexplained in the expression (e.g., comfort, convenience, safety).
  - `B_1` is a set coefficients describing the level-of-service (in travel time) provided by mode i (e.g., in-vehicle time, wait time, walk time)
  - `B_2`	is a set of coefficients describing travel cost, (e.g., transit fare, automobile operating cost, parking costs)
  - `B_3`	is a set of coefficients describing the specific attributes of the trip interchange (e.g.,   - Central Business District destination, park and ride lot use)
  - `B_4`	is a set of coefficients describing the influence of each socio-economic characteristic of the traveler (e.g., income group, auto ownership)

The `B_0` are calibrated to match total mode split targets in the region, and
are stored in
[Params/mc/MC_Constants.csv](https://github.com/pbsag/winfred/blob/master/Params/mc/MC_Constants.csv):

| Name   | HBW     | HBO     | NHB     | HBSC    |
|--------|---------|---------|---------|---------|
| K_SR   | -0.8972 | 0.0855  | -0.0354 | -1.9381 |
| K_TRN  | -2.2470 | -2.5767 | -8.3569 | 0.0000  |
| K_NMOT | -8.7922 | -0.3025 | -1.5180 | -25.9715|
| K_PREM | 0       | 0       | 0       | 0       |

The `B_1` through `B_4` parameters are asserted based on extensive experience applying mode choice models in multiple regions, and are stored in [Params/mc/MC_Coefficients](https://github.com/pbsag/winfred/blob/master/Params/mc/MC_Coefficients.csv)

| Variable Description                                                                                         | Variable  | HBW      | HBO      | NHB      | HBSC     |
|--------------------------------------------------------------------------------------------------------------|-----------|----------|----------|----------|----------|
| Coefficient of in-vehicle travel time                                                                        | CIVTT     | -0.025   | -0.015   | -0.02    | -0.015   |
| Coefficient of short wait time (< 5 mins)                                                                    | CSWAIT    | -0.05625 | -0.03375 | -0.045   | -0.03375 |
| Coefficient of long wait time (>= 5 mins)                                                                    | CLWAIT    | -0.025   | -0.015   | -0.02    | -0.015   |
| Coefficient of transfer wait time                                                                            | CXWAIT    | -0.0625  | -0.0375  | -0.05    | -0.0375  |
| Coefficient of travel cost (ex: auto operating cost or transit fare)                                         | CCOST     | -0.00158 | -0.00237 | -0.00253 | -0.18    |
| Coefficient of terminal time (out of vehicle time)                                                           | CTERML    | -0.0625  | -0.0375  | -0.05    | -0.0625  |
| coeffiecient on walk access time to transit                                                                  | CWALK     | -0.0625  | -0.0375  | -0.05    | -0.0375  |
| Coefficient on short walk distance (set by DwalkBike)                                                        | CWALK1    | -0.0625  | -0.0375  | -0.05    | -0.0375  |
| Coefficient on long walk distance (set by DwalkBike)                                                         | CWALK2    | -0.09375 | -0.05625 | -0.075   | -0.05625 |
| Coefficient on short bike distance (set by DwalkBike)                                                        | CBIKE1    | -0.0625  | -0.0375  | -0.05    | -0.0375  |
| Coefficient on long bike distance (set by DwalkBike)                                                         | CBIKE2    | -0.09375 | -0.05625 | -0.075   | -0.05625 |
| Short and Long Walk / Bike threshold                                                                         | DWalkBIKE | 1        | 1        | 1        | 1        |
| Mode Choice Nesting Coefficient Level1                                                                       | NC1       | 0.5      | 0.5      | 0.5      | 0.5      |
| Mode Choice Nesting Coefficient Level2                                                                       | NC2       | 0.5      | 0.5      | 0.5      | 0.5      |
| Boolean: CBD MC calibration constant                                                                         | CBD       | 0        | 0        | 0        | 0        |
| Coefficient on Number of transfers                                                                           | NXFER     | 0        | 0        | 0        | 0        |
| Auto operating cost (cents/mile)                                                                             | AUTOCOST  | 13.6     | 13.6     | 13.6     | 13.6     |
| Share ride auto occupancy factor                                                                             | SHAREFAC  | 2        | 2        | 2        | 2        |
