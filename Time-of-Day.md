The WinFred model converts daily productions and attractions into trips from origins to destinations by four time periods:

| Time Period | Time Range       |
|-------------|------------------|
| AM          | 6:00am – 8:59am  |
| Midday (MD) | 9:00am – 2:59pm  |
| PM          | 3:00pm – 5:59pm  |
| Night (NT)  | 6:00pm – 5:59am  |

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
| HBWPA      | 0.3416  | 0.075   | 0.0753  | 0.0081  | 0.5   |
| HBWAP      | 0       | 0.0904  | 0.1016  | 0.308   | 0.5   |
| HBOPA      | 0.0729  | 0.2185  | 0.106   | 0.1026  | 0.5   |
| HBOAP      | 0.0188  | 0.1731  | 0.1602  | 0.1479  | 0.5   |
| HBSchoolPA | 0.4701  | 0.0299  | 0       | 0       | 0.5   |
| HBSchoolAP | 0       | 0.249   | 0       | 0.251   | 0.5   |
| NHBPA      | 0.0346  | 0.2842  | 0.0425  | 0.1387  | 0.5   |
| NHBAP      | 0.0346  | 0.2842  | 0.0425  | 0.1387  | 0.5   |
