Transit networks in the WinFred model are stored as `.LIN` files in each scenario.
The `Base` scenario therefore contains the 2015 transit network, and the `EC_2040`
scenario contains the long-term transit plan network. In addition, there is one additional
transit network stored in [`_extra/lin_files`](https://github.com/pbsag/winfred/tree/master/_extra/lin_files):

  - [`half_headway.lin`](https://github.com/pbsag/winfred/blob/master/_extra/lin_files/half_headway.lin) is the 2015 network with all headways cut in half for a sensitivity analysis.


Each transit line file is a text file where each route has the following attributes:

  - `NAME` The Route name or number.
  - `ONEWAY` Whether the route is oneway (`T` means one way). Because WinFred runs its buses in paired route numbers, all routes are one-way.
  - `HEADWAY[1]` Peak period headway in minutes.
  - `HEADWAY[2]` Off-Peak period headway in minutes.
  - `MODE` The mode of the service. Buses are `21`, Starline trolley is `22`, and . See the [Mode Choice](Mode-Choice) and [Transit](Transit) module guides for details.
```
LINE NAME="Northside-Westminster NB", ONEWAY=T, HEADWAY[1]=80, HEADWAY[2]=210,
     MODE=21, OPERATOR=1, N=2897, -2898, 2893, -2894, 2860, 2895,
     3807, 2877, -2896, 2890, 3669, -5780, 5782, -5778, 2879, -2880,
     2881, -2081, 2140, 3676, -3653, 3648, -3640, -3417, -3449,
     3447, 3448, 3650, 3670
     ...
```  


Zonal walk percent and parking cost parameters are stored in `TrnWalkPercent.dbf` in each scenario. It captures the coverage of transit stops within each zone, which directly relates to transit mode.


### Coding Scenarios
Documentation on editing transit line layers is available in the Cube application help. To edit a transit network for a new scenario:

  - Move a starting `.LIN` file into the scenario `Input/` directory, and rename it to `TROUTE.LIN`
  - Make the edits to `TROUTE.LIN` using a text editor or the Cube transit layer editing tools.
  - The edits can involve alignment changes, peak or off-peak headways, or changes to the transit mode.
