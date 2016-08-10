The WinFred model converts daily productions and attractions into trips from origins to destinations by four time periods:

| Time Period | Time Range       |
|-------------|------------------|
| AM          | 6:00am – 9:59am  |
| Midday (MD) | 10:00am – 2:59pm |
| PM          | 3:00pm – 6:59pm  |
| Night (NT)  | 7:00pm – 5:59am  |

![Time-of-Day model application.](images/io_tod.png)

**Inputs**

  - `OUTPUT/@PURP@_MCTRIPS.MAT` Production-attraction matrix by purpose and mode.
  - `Output/IEEI_{Year}_@PERIOD_NAME@.MAT` Internal-external matrix by period.
  - `Output/EE_{Year}_@PERIOD_NAME@.MAT` External-external matrix by period.
  - `Output/CV_{Year}_@PERIOD_NAME@.MAT` Commercial vehicle matrix by period.
  - `Params/TOD_FACS.DBF`
  
**Parameters**

  - [`Params/TOD_FACS.DBF`](https://github.com/pbsag/winfred/blob/master/Params/TOD_FACS.DBF) Time-of-day factors.

**Outputs**

  - `Output/ODAUTO_@PERIOD_NAME@.MAT` Auto origin-destination matrix by period.
  - `Output/PK_Transit.MAT` Peak period transit OD matrix.
  - `Output/OP_Transit.MAT` Off-peak transit OD matrix.

The time of day factors are applied by period, and simultaneously convert production-attraction flows to origin-destination flows by time of day.

  
| purp       | AM      | MD      | PM      | NT      | Daily |
|------------|---------|---------|---------|---------|-------|
| HBWPA      | 0.36428 | 0.07183 | 0.04151 | 0.02238 | 0.5   |
| HBWAP      | 0.00446 | 0.08215 | 0.0566  | 0.35679 | 0.5   |
| HBOPA      | 0.13377 | 0.16983 | 0.04945 | 0.14696 | 0.5   |
| HBOAP      | 0.04231 | 0.15384 | 0.11683 | 0.18702 | 0.5   |
| HBSchoolPA | 0.4765  | 0.00389 | 0       | 0.01961 | 0.5   |
| HBSchoolAP | 0       | 0.23583 | 0.03749 | 0.22668 | 0.5   |
| NHBPA      | 0.0833  | 0.24285 | 0.03133 | 0.14251 | 0.5   |
| NHBAP      | 0.0833  | 0.24285 | 0.03133 | 0.14251 | 0.5   |
