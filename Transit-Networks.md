
Transit networks in the WinFred model are stored as `.LIN` files in each scenario.
The `Base` scenario therefore contains the 2012 transit network, and the `EC_2040`
scenario contains the long-term transit plan network. In addition, there are two additional
transit networks stored in [`_extra/lin_files`](https://github.com/pbsag/winfred/tree/master/_extra/lin_files):

  - [`half_headway.lin`](https://github.com/pbsag/winfred/blob/master/_extra/lin_files/half_headway.lin) is the 2012 network with all headways cut in half for a sensitivity analysis.
  - [`med_term.lin`](https://github.com/pbsag/winfred/blob/master/_extra/lin_files/med_term.lin) is the medium-term transit plan network.
  
Each transit line file is a text file where each route has the following attributes:

  - `NAME` The Route name or number.
  - `ONEWAY` Whether the route is oneway (`T` means one way). Because WinFred runs its buses in paired route numbers, all routes are one-way.
  - `HEADWAY[1]` Peak period headway in minutes.
  - `HEADWAY[2]` Off-Peak period headway in minutes.
  - `MODE` The mode of the service. Buses are `21`, Starline trolley is `22`, and . See the [Mode Choice](Mode-Choice) and [Transit](Transit) module guides for details.
```
LINE NAME="11", ONEWAY=T, HEADWAY[1]=30, HEADWAY[2]=60, MODE=21,
     OPERATOR=1, N=3746, -3668, 3590, 3587, -3592, 3637, 3652,
     -3685, -3696, 3700, 3701, 5693, 3509, -3521, -3531, 3538,
     ...
```  

### Coding Scenarios
Documentation on editing transit line layers is available in the Cube application help. To edit a transit network for a new scenario:

  - Move a starting `.LIN` file into the scenario `Input/` directory, and rename it to `TROUTE.LIN`
  - Make the edits to `TROUTE.LIN` using a text editor or the Cube transit layer editing tools.
  - The edits can involve alignment changes, peak or off-peak headways, or changes to the transit mode.
