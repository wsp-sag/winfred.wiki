
## External Trips

![External Trips Application](images/io_ee.png)

**Inputs**

  - `EXTERNALTRIPS.DBF` External station volumes.
  - `EE_Seed.MAT` Seed matrix for EE trips.
  - `se.dbf` Socioeconomic file for the scenario
  - `Output/IMPED11.MAT` Free-flow travel time and distance skims.

**Parameters**

**Outputs**

  - `Output/NHBNR_PA_{year}.DBF` Non-home-based, non-resident productions and attractions.
  - `Output/IEEI_{year}_{period}.MAT` Internal-External trip matrix by period.
  - `Output/EE_{year}_{period}.MAT` External-External trip matrix by period.
  - `Output/Hwyskim.mat` Free-flow travel time and distance skims (cleaned)

### Coding scenarios
The total volume of external trips is determined by two numbers in the
`EXTERNALTRIPS.DBF` input table. The `EXTTOTAL` field is the count supplied by
VDOT, which is multiplied by the `AADT_FAC` field to get the total volume. That
is, to adjust the total volume using an external station an analyst adjusts the
`AADT_FAC` column.

To change the balance between EE and IEEI trips using an external station,
adjust the ratio between these fields.

### External-External Trips
The EE model takes the volume of EE trips allotted by the `EXTERNALTRIPS.DBF`
file and distributes them to the other external stations using iterative
proportional fitting. The seed matrix for the IPF process is the `EE_Seed.MAT`
input file.


### Internal-External Trips
Internal-external trips produced at the external stations are "attracted" to
zones in the model region according to the coefficients given in the table
below, which are hard-coded into the
[`EE_TripGen.s`](https://github.com/pbsag/winfred/blob/master/CUBE/EE_TripGen.S)
script. These trips are distributed via a gravity model, coded in
[`EE_TripDistribution.s`](https://github.com/pbsag/winfred/blob/master/CUBE/EE_TripDistribution.S).

| Variable                    | Coefficient       |
|-----------------------------|-------------------|
| Households                  | 0.491             |
| Industry                    | 0.217             |
| Service                     | 0.146             |
| High-traffic Retail + Office| 0.137             |
| Retail                      | 0.193             |
| Special Generator           | 0.500             |

## Commercial Vehicles

![Commercial Vehicle Application](images/io_cv.png)

**Inputs**

  - `Input/se.dbf` Socioeconomic file for the scenario
  - `Output/Hwyskim.mat` Free-flow travel time and distance skims (cleaned)

**Parameters**

  - [`Params/CVRates.csv`](https://github.com/pbsag/winfred/blob/master/Params/CVRates.csv) Commercial vehicle trip rates.

**Outputs**

  - `Output/CV_{year}_{period}.MAT` Origin-destination matrix by period.

The CV module produces and attracts trips for trucks and commercial vehicles
based on the CV trip rates. These trips are then distributed via a gravity
model.
