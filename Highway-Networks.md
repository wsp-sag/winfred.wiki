The WinFred highway network is a Cube `.net` file. There is one master network delivered with the model that can be used to generate Base, Future Year No Build and Future Year Build scenarios.

  - [`Base/Master_highway.net`](https://github.com/pbsag/winfred/blob/master/base/Master_highway.net).

The existing plus committed projects, as well as the 2040 long-range plan projects from WinFred city and VODT are listed in the table below.

| Project                                            | Change in Model                                                                            |
|----------------------------------------------------|--------------------------------------------------------------------------------------------|
| *Existing + Commited projects*                     |                                                                                            |
| Valley Mill Rd                                     | Realign and winden to 4 lanes                                                              |
| Route 11 from I-81 to Route 37 ramp                | Add WB through lane                                                                        |
| Route 277 (Fairfax Pike)                           | Winden Route 277 to 4 lanes total                                                          |
| Route 37 Exit 310                                  | Lane configurations change                                                                 |
| Tevis St. - Airport Rd.                            | E Tevis St. extension, 4 lanes total                                                       |
| *2040 Long-range Plan projects*                    |                                                                                            |
| Route 37 eastern bypass                            | Construck limited access divided highway with 4 lanes total and speed limit of 65 mph      |  
| Stephens city bypass                               | Construck limited access divided highway with 4 lanes total and speed limit of 65 mph      |   
| I-81 Exit 313                                      | Improve interchange to five through-lanes, two left-turn lanes, two left-merge lane        |
| Warrior Drive                                      | Widen to 4-lane cross section                                                              |
| Warrior Drive extension                            | Warrior Drive extension, to proposed interchange, 2 lanes total, 40 mph                    |
| Interchange at Route 37 and Warrior Drive          | Construct interchange                                                                      |
| Interchange at Route 37 and Route 522              | Construct interchange                                                                      |                       


### Network Fields
The fields in the network are shown in the table below.

|Field       |Description                                                               |
|:---------- |:-------------------------------------------------------------------------|
|`A`         |Starting node                                                             |
|`B`         |Ending node                                                               |
|`ID`        |Link ID (see note below)                                                  |
|`LENGTH`    |Link distance in miles, as measured by CUBE                               |
|`DIR`       |Directional key, should be `0`                                            |
|`DISTANCE`  |Link distance in miles, if different from measured `LENGTH`               |
|`ROUTE_NAME`|Route name                                                                |
|`AAWDT`     |2015 VDOT count volume                                                    |
|`TMS_ID`    |Count location ID                                                         |
|`SCREENLN`  |Screenline identifier                                                     |
|`TUNNEL`    |Y if a tunnel, N or NA if otherwise.                                      |
|`BRIDGE`    |Y if a bridge, N or NA if otherwise.                                      |
|`TRK_PHB`   |Y if trucks prohibited, N if otherwise.                                   |
|`PED_PHB`   |Y if pedestrians prohibited, N if otherwise.                              |
|`TRAFF_PHB` |Y if vehicles prohibited, N if otherwise.                                 |
|`NETWRK_2015A`|1 if in the 2015 network, 0 if otherwise.                                      |
|`FACTYPE_2015A`    |Facility type for 2015 base network (see below).                                      |
|`LANES_2015A`   |Number of one-directional lanes for 2015 base network.                                   |
|`POST_SPD_2015A`   |Posted speed limit for 2015 base network.                              |
|`NETWRK_2040NB`|1 if in the 2040 no build network, 0 if otherwise.                                      |
|`FACTYPE_2040NB`    |Facility type for 2040 no build network (see below).                                      |
|`LANES_2040NB`   |Number of one-directional lanes for 2040 no build network.                                   |
|`POST_SPD_2040NB`   |Posted speed limit for 2040 no build network.                              |
|`NETWRK_2040B`|1 if in the 2040 build network, 0 if otherwise.                                      |
|`FACTYPE_2040B`    |Facility type for 2040 build network (see below).                                      |
|`LANES_2040B`   |Number of one-directional lanes for 2040 build network.                                   |
|`POST_SPD_2040B`   |Posted speed limit for 2040 build network.                              |


A few notes on the fields:

  - `ID` is the linkid on the original shapefile VDOT provided as a starting point. Links that have been added to the network may not have this field, as Cube treats the `A:B` combination as its only unique link key.
  - `DISTANCE`. When a user draws a new link, Cube automatically calculates the `LENGTH` field. But as many links are longer than their straight-line distances, calculations in the winfred model instead use the `DISTANCE` field that should be set manually if it is different from `LENGTH`
  - `DIR` is available to reverse one-way links that are drawn in the wrong direction. It is preferred to reverse these links or to draw them in the correct location.



The values of `FACTYPE` are described in the table below:

| FACTYPE| Name                        |
|-------:|:----------------------------|
|       1|Interstate/Principal Freeway |
|       2|Minor Freeway                |
|       3|Principal Arterial           |
|       4|Major Arterial               |
|       5|Minor Arterial               |
|       6|Major Collector              |
|       7|Minor Collector              |
|       8|Local                        |
|       9|High-speed Ramp              |
|      10|Low-speed Ramp               |
|      11|Centroid Connector           |
|      12|External Station Connector   |

### Coding Scenarios
The following attributes should not be changed because they are constructed by
Cube: `A`, `B`, `LENGTH`. The `AAWDT`, `TMS_ID`, and `SCREENLN` fields are only used for model
validation. `TUNNEL` and `BRIDGE` are purely informational, and do not affect
any model results.

Other fields in the master network may be changed as necessary to represent the
scenario under study. Code `NETWRK_*` field accordingly for link existence in one scenario. Fields that affect the link capacity are `FACTYPE_*`,
`LANES_*`, and `POST_SPD_*`. These same fields affect the free-flow travel time, plus `LENGTH` or `DISTANCE`
(the longer of the two is used). The `*_PHB` fields will prohibit certain
vehicle types from using that link.

New links will require the analyst to alter each of the network fields;
documentation on drawing new links is available in the CUBE application manager.
It is often easier to copy and paste an existing link with similar attributes
than to draw an entirely new one.
