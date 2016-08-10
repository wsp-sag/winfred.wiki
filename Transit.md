

## Transit Network
The Transit network module builds cost skims based on the highway and transit networks,
transit fares, wait times, and walk access.

![Transit network module.](images/transit_skims.png)

**Inputs**

  - `Output/WinFredBase{year}{alternative}.dbf` Base highway network output from [the network setup](Network-Setup) module, with area types and capacities.
  - [`Input/TROUTE.LIN`](https://github.com/pbsag/winfred/blob/master/Base/Input/TROUTE.LIN) Input transit line layer (see [the transit network page](https://github.com/pbsag/winfred/wiki/Transit-Networks) for details on editing this file).
  
**Parameters**

  - [`Params/transit/TRANSPD.dbf`](https://github.com/pbsag/winfred/blob/master/Params/transit/TRANSPD.dbf) Transit speed values.  
  - [`Params/transit/TSYSD.PTS`](https://github.com/pbsag/winfred/blob/master/Params/transit/TSYSD.PTS) Mode, operator, and wait time definitions.
  - [`Params/transit/TFARES.FAR`](https://github.com/pbsag/winfred/blob/master/Params/transit/TFARES.FAR) Transit fare system.
  - [`Params/transit/WalkBus.FAC`](https://github.com/pbsag/winfred/blob/master/Params/transit/WalkBus.FAC) Factors for walk to bus paths.
  - [`Params/transit/WalkPrem.FAC`](https://github.com/pbsag/winfred/blob/master/Params/transit/WalkPrem.FAC) Factors for walk to premium paths.

**Outputs**

These same files exist for peak and off-peak periods.

  - `Output/*_TransitWalk.NET` Network with walk access links to transit stops.
  - `Output/*_TSKIMBus.MAT` Bus mode skim matrix.
  - `Output/*_TSKIMPrem.MAT` Premium mode skim matrix.
  - `Output/*_TPATHBus.MAT` Bus shortest path.
  - `Output/*_TPATHPrem.MAT` Premium shortest path.


### Transit speeds

The model [sets transit speeds](https://github.com/pbsag/winfred/blob/master/CUBE/TransitSpeeds.S) as a fraction of the highway free-flow speed depending on area type and facility type, using factors in the table below, stored in  [`Params/transit/TRANSPD.dbf`](https://github.com/pbsag/winfred/blob/master/Params/transit/TRATRANSPD.dbf).

| Facility                             | FACTYPE | CBD   | Urban | Exurban | Suburban | Rural |
|--------------------------------------|---------|-------|-------|---------|----------|-------|
| *Local bus transit speed ratios*     |         |       |       |         |          |       |
| Limited Access                       | 1,2     | 0.6   | 0.6   | 0.6     | 0.6      | 0.6   |
| Arterials                            | 3,4,5   | 0.5   | 0.5   | 0.46    | 0.4      | 0.6   |
| Collectors                           | 6,7     | 0.4   | 0.4   | 0.5     | 0.5      | 0.6   |
| Local Roads                          | 8       | 0.45  | 0.45  | 0.5     | 0.5      | 0.6   |
| Ramps                                | 9,10    | 0.5   | 0.5   | 0.5     | 0.5      | 0.5   |
| Centroids, Ext. links                | 11,12   | 1     | 1     | 1       | 1        | 1     |
| *Trolley/Premium transit speed*      |         |       |       |         |          |       |
| Limited Access                       | 1,2     | 0.861 | 0.861 | 0.861   | 0.861    | 0.861 |
| Arterials                            | 3,4,5   | 0.734 | 0.734 | 0.692   | 0.665    | 0.861 |
| Collectors                           | 6,7     | 0.645 | 0.694 | 0.703   | 0.703    | 0.861 |
| Local Roads                          | 8       | 0.691 | 0.691 | 0.715   | 0.715    | 0.861 |
| Ramps                                | 9,10    | 0.861 | 0.861 | 0.861   | 0.861    | 0.861 |
| Centroids, Ext. links                | 11,12   | 1     | 1     | 1       | 1        | 1     |

Transit travel times are computed on a link-by-link basis in the highway
network. Travel times for transit vehicles that operate in mixed-flow traffic
are typically a function of auto travel time. The auto-transit time
relationships used in WinFred region are categorized by facility type, area type
and mode. Table 5 shows a lookup table used in the WinFred model for transit to
highway speed ratios by facility type, area type and mode. These speed ratios
were borrowed from the Olympus model in Florida. Two sets of speed ratios are
used in the model – one set for local bus mode and the other set is for trolley
and premium transit modes. Transit speed ratios for local bus in general are
lower than the premium transit service.

### Walk access connectors
The model [builds walk access connectors](https://github.com/pbsag/winfred/blob/master/CUBE/Build_WalkAccess_Connectors.S)
between zones and all bus transit stops based on the
[`Params/transit/WalkBus.FAC`](https://github.com/pbsag/winfred/blob/master/Params/transit/WalkBus.FAC)
and
[`Params/transit/WalkPrem.FAC`](https://github.com/pbsag/winfred/blob/master/Params/transit/WalkPrem.FAC)
factor files.

A transit rider walking from a centroid to a transit stop is represented in the
network by a walk access connector. The path from a centroid to a stop is based
on the shortest highway distance from the centroid to the transit stop. An
average walking speed of 2.5 miles per hour is assumed. The travel time of the
shortest distance is computed and stored in the cost variable on the access
connector. A maximum of 5 walk access connectors are built from the centroids to
all transit stops within a 0.6 mile radius from the centroid. Walk access
connectors are usually generated as two-way legs to allow movement in both
directions.

### Path cost
The model [calculates transit costs](https://github.com/pbsag/winfred/blob/master/CUBE/Trn_Skims_PK.S)
for peak and off-peak time periods based on the transit link travel time (above),
walk access times, initial wait and transfer times, the transit fare, and mode-specific factors.

The wait time for a transit service is half of the service headway, but
with a minimum wait time of two minutes and a maximum wait time of 30 minutes.
The transit fares as well as transfer fares are stored in
[`Params/transit/TFARES.FAR`](https://github.com/pbsag/winfred/blob/master/Params/transit/TFARES.FAR),
and are reproduced below.

| Mode             | Initial | Transfer Bus | Transfer Trolley | Transfer Premium |
|------------------|---------|--------------|------------------|------------------|
| Local Bus        | 1.5     | 0            | 0                | 0.5              |
| Starline Trolley | 0       | 1.5          | 0                | 2                |
| Premium Service  | 2       | 0            | 0                | 0                |

The resulting skims are passed to the mode choice and destination choice models. The
skim matrices contain the following measures:
  
| Number | Title   | Skim           |
| ------ | ------- | ---------------|
|1       | WALKTIME| Walk access time |
|2       | BUSTIME | Local bus travel time |
|3       | TRTIME  | Trolley travel time |
|4       | PREMTIME| Premium transit travel time |
|5       | XFER    | Number of transfers |
|6       | IWAIT   | Initial wait time |
|7       | XWAIT   | Transfer wait time |
|8       | FARE    | Transit fare |
|9       | TOTTIME | Total time |


## Transit Assignment
The [transit assignment module](https://github.com/pbsag/winfred/blob/master/CUBE/Transit_Assignment_PK.S)
loads the transit trips from the mode choice model onto individual shortest-path
services in the transit network.

![Transit Assignment module.](images/transit_assignment.png)

**Inputs**

These same files exist for peak and off-peak periods.

  - `Output/*_TransitWalk.NET` Network with walk access links to transit stops.
  - `Output/*_TPATHBus.MAT` Bus shortest path.
  - `Output/*_TPATHPrem.MAT` Premium shortest path.
  - `Output/*_Transit.mat` Period transit trips as determined by the [mode choice](Mode-Choice) module.
  
**Outputs**

  - `Output/Trn_*.NET` Loaded transit network
  - `Output/Trn_*.dbf` Transit volumes by route and node.
