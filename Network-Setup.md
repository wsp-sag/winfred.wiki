The first step in the WinFred model is a network setup step, which accomplishes a number of tasks.

![Network setup application](images/io_network.png)

**Inputs**

  - `Base/Master_highway.net` Starting highway network for the scenario.
  - `Input/se.dbf` Socioeconomic file for the scenario

Refer to [Network Manager](Network-Manager) for details on `Base/Master_highway.net`

**Parameters**

  - [`AT.dbf`](https://github.com/pbsag/winfred/blob/master/Params/AT.dbf) Area type index parameters.

**Outputs**
  - `Output/ZONAL AT{Year}{Alternative}.DBF` Zonal database with area types.
  - `Output/IMPED11.MAT` Free-flow travel time and distance skims.

> The names of output files are partially dependent on the catalog keys.

## Extract Scenario Network
The extraction is handled as a part of the network setup and needs no user
modification to the [script](https://github.com/pbsag/winfred/blob/master/CUBE/NBNET00A.S). Details on coding the master network are available in the [highway inputs documentation](Highway-Networks).

## Area Type
The WinFred model classifies zones and neighboring links by area type to use in [link capacity calculations](Network-Setup#link-capacity-calculations).

The VDOT policy manual provides an area type classification table mapping levels
of employment density and population density to five area types. The types are:

  1.	CBD - note that this is reserved for manually defined areas.
  2.	Urban
  3.	Exurban (dense suburban)
  4.	Suburban
  5.	Rural

The WinFred model calculates an area type index based on socioeconomic activity
surrounding a zone; values of this index determine the model area type,
calibrated against current conditions. The index for a zone `z` is:

![Area type equation](images/at_equation.png)

Where

  - `I` is the set of zones near to `z`, defined as within one and a half miles. Users can adjust this value with the `Radius` key in the [model catalog](Catalog-and-Scenarios), though this is not recommended.
  - `HH` is the number of households in the zone.
  - `EMP` is the number of jobs in the zone.
  - `alpha` is an optional constant relating the relative importance of employment to households in determining area type. This is currently set to 1.
  - `Area` is the area of the TAZ in acres.

In this way, the index is a spatial moving average of the household and
employment density.  The table below shows the area type indexes in the WinFred
model, as well as the number of zones in the model resulting from these
definitions in the base year. These index values are set in the
[Params/AT.dbf](https://github.com/pbsag/winfred/blob/master/Params/AT.dbf).
The figure following gives the location of these zones.

| Area Type | Description | Index Value | Count |
|-----------|-------------|-------------|-------|
| 5         | Rural       | 0           | 69    |
| 4         | Suburban    | 0.5         | 58    |
| 3         | Exurban     | 5           | 16    |
| 2         | Urban       | 7           | 26    |
| 1         | CBD         | 30          | 0     |

![Zonal area types.](images/fig_areacuts.png)


## Free flow speeds

The posted speed limit is used as the free flow speeds for the link.


## Link capacities

Link capacities are developed from Highway Capacity Manual and are adjusted by area type and facility type. Table below shows these values.

| FACTYPE|FACILITY                     | LUD|LANDUSEDEN | LINKID|   CAP|  CAPD|
|-------:|:----------------------------|---:|:----------|------:|-----:|-----:|
|       1|Interstate/Principal Freeway |   1|Urban      |     11|  2000|  1800|
|       1|Interstate/Principal Freeway |   2|Suburban   |     12|  1800|  1530|
|       1|Interstate/Principal Freeway |   3|Rural      |     13|  1800|  1530|
|       2|Minor Freeway                |   1|Urban      |     21|  1900|  1710|
|       2|Minor Freeway                |   2|Suburban   |     22|  1700|  1445|
|       2|Minor Freeway                |   3|Rural      |     23|  1800|  1530|
|       3|Principal Arterial           |   1|Urban      |     31|  1600|  1440|
|       3|Principal Arterial           |   2|Suburban   |     32|  1350|  1148|
|       3|Principal Arterial           |   3|Rural      |     33|  1300|  1105|
|       4|Major Arterial               |   1|Urban      |     41|  1600|  1440|
|       4|Major Arterial               |   2|Suburban   |     42|  1350|  1148|
|       4|Major Arterial               |   3|Rural      |     43|  1300|  1105|
|       5|Minor Arterial               |   1|Urban      |     51|  1200|  1140|
|       5|Minor Arterial               |   2|Suburban   |     52|  1100|   990|
|       5|Minor Arterial               |   3|Rural      |     53|  1000|   900|
|       6|Major Collector              |   1|Urban      |     61|  1050|   998|
|       6|Major Collector              |   2|Suburban   |     62|   825|   743|
|       6|Major Collector              |   3|Rural      |     63|   700|   630|
|       7|Minor Collector              |   1|Urban      |     71|   950|   903|
|       7|Minor Collector              |   2|Suburban   |     72|   550|   495|
|       7|Minor Collector              |   3|Rural      |     73|   500|   450|
|       8|Local                        |   1|Urban      |     81|   950|   903|
|       8|Local                        |   2|Suburban   |     82|   550|   495|
|       8|Local                        |   3|Rural      |     83|   500|   450|
|       9|High-speed Ramp              |   1|Urban      |     91|  1200|  1140|
|       9|High-speed Ramp              |   2|Suburban   |     92|  1100|   990|
|       9|High-speed Ramp              |   3|Rural      |     93|  1000|   900|
|      10|Low-speed ramp               |   1|Urban      |    101|  1200|  1140|
|      10|Low-speed ramp               |   2|Suburban   |    102|  1100|   990|
|      10|Low-speed ramp               |   3|Rural      |    103|  1000|   900|
|      11|Centroid Connector           |   1|Urban      |    111| 10000| 10000|
|      11|Centroid Connector           |   2|Suburban   |    112| 10000| 10000|
|      11|Centroid Connector           |   3|Rural      |    113| 10000| 10000|
|      12|External Station Connector   |   1|Urban      |    121| 10000| 10000|
|      12|External Station Connector   |   2|Suburban   |    122| 10000| 10000|
|      12|External Station Connector   |   3|Rural      |    123| 10000| 10000|


## Initial skims

As the last step in network setup, the WinFred model computes initial travel time
and distance skims based on the free-flow speed. These speeds are used in the initial trip distribution and mode choice models, before model [feedback](Feedback).
