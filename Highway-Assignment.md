The WinFred model assigns period origin-destination patterns to the highway network in four periods.


![Highway assignment model application.](images/io_assignment.png)

**Inputs**

  - `Output/WinFredBase{Year}{Alternative}.NET` Network with area types, free-flow speeds, and capacities.
  - `Output/ODAUTO_@PERIOD_NAME@.MAT` Auto origin-destination matrix by period.
  - `Output/ZONAL_AT{Year}{Alternative}.DBF` Zonal database defining area type for each zone.

**Parameters**

  - [`Params/Term_Time.dbf`](https://github.com/pbsag/winfred/blob/master/Params/Term_Time.dbf) Terminal times by area type.

**Outputs**

  - `Output/SL_Loaded_@PERIOD_NAME@.MAT` Select link origin-destination output.
  - `Output/LOADED_{Year}{Alternative}.NET` Output loaded highway network with speeds, volumes, and volume-to-capacity ratios at two levels of service.
  - `Output/PK_CNG_HwySkim.MAT` Congested travel time skim, to be fed back to [mode choice](Mode-Choice) and [destination choice](Trip-Distribution) modules.
  - `Output/Hwy_eval.csv` Highway link evaluation (comparison to counts, etc.)
  - `Output/Hwy_eval_period.csv` Highway link evaluation by time of day.
  - `Output/Hwy_eval_links.csv` Highway link table with link volumes and counts.

> The `Hwy_eval*.csv` files are primarily used for base-year calibration
purposes, and will not not normally be an evaluation metric.

## Assignment Details

The algorithms used in traffic assignment attempt to replicate the process of
choosing the best path between a given origin and destination.  For the WinFred
model, the algorithm used for assignment is an equilibrium assignment.  This
widely accepted best practice approach produces link loadings by optimally
seeking user-equilibrium path loadings reflecting user path choices as
influenced by congestion on the network.  During the assignment process, the
trip table is assigned to the highway network over multiple iterations.  At the
end of each iteration, link travel times are recalculated using the total link
demand and compared to the link travel times of the previous iteration.  The
aggregate change of link travel times between the current iteration and the
previous is compared against the convergence criteria.  Thus, the number of
iterations is determined by a user defined closure parameter (set to 0.00001 for
the WinFred model) or for a maximum number of iterations (set to 250 for the WinFred
model).  The final assignment represents an optimum combination of previous
assignments using the Frank-Wolfe algorithm.  

For a given iteration, the volume-delay function is used to update the link
speeds based on the previous iteration’s vehicle demand and the link capacity.
The Bureau of Public Roads (BPR) function is used for the WinFred model. The
formulation of this function is shown below.

![BPR function](images/eq_bpr.png)

Where:

  - `T_c` congested link travel time
  - `T_0` initial link (free flow) travel time
  - `V` assigned traffic volume
  - `C` link capacity
  - `a`, `b` calibration parameters

The values of alpha and beta vary by facility type group, and are shown in the table below.

| Facility Type Number | Facility Type  | Alpha | Beta |
|----------------------|----------------|-------|------|
| 1 | Freeway        | 0.65  | 4.5  |
| 2 | Major Arterial | 0.65  | 4    |
| 3 | Minor Arterial | 0.83  | 2.8  |
| 4 | Collector      | 0.2   | 4    |
| 5 | Local          | 0.6   | 5.5  |




## Select Link

The select link module runs each time the highway assignment is called. The user
selects the links to analyze based on the `SelectLink` key in the Cube catalog.
See the documentation on the voyager `PATHLOAD` application for how to specify this key.
