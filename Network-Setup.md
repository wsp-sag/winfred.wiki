The first step in the WinFred model is a network setup step, which accomplishes a number of tasks.

![Network setup application](images/io_network.png)

**Inputs**

  - `MasterNetwork/Master_highway.net` Starting highway network for the scenario.
  - `Input/se.dbf` Socioeconomic file for the scenario

Refer to [Network Manager](Network-Manager) for details on `MasterNetwork/Master_highway.net`
  
**Parameters**

  - [`AT.dbf`](https://github.com/pbsag/winfred/blob/master/Params/AT.dbf) Area type index parameters.

**Outputs**
  - `Output/highway.net` Starting highway network for the scenario.
  - `Output/WinFredBase{Year}{Alternative}.NET` Network with area types, free-flow speeds, and capacities.
  - `Output/ZONAL AT{Year}{Alternative}.DBF` Zonal database with area types.
  - `Output\IMPED11.MAT` Free-flow travel time and distance skims.

> The names of output files are partially dependent on the catalog keys.

## Extract Scenario Network 
The extraction is handled as a part of the network setup and needs no user
modification to the [script](https://github.com/pbsag/winfred/blob/master/CUBE/Extract_Scenario_Network.S). Details on coding the master network are available in the [highway inputs documentation](Highway-Networks). 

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

![](images/at_equation.png)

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
| 5         | Rural       | 0           | 28    |
| 4         | Suburban    | 0.5         | 135   |
| 3         | Exurban     | 5           | 28    |
| 2         | Urban       | 7           | 14    |
| 1         | CBD         | 30          | 0     |

![Zonal area types.](images/fig_areacuts.png)


## Link Capacity Calculations

The WinFred model calculates link capacities using an [R package](R-Modules) called `hcmr` that
is installed with the model's R library. This package was funded by the North
are available in the [package manual](includes/hcmr-manual.pdf).

The hcmr source code is available for review in `R/hcmr_1.1.1.tar.gz`. Modifying the 
hcmr code is not supported, but is possible by editing the source code and reinstalling the edited code 
in the R distribution. For details on installing R packages, see this [thread](http://stackoverflow.com/questions/1474081/how-do-i-install-an-r-package-from-source).

The package [calculates](https://github.com/pbsag/winfred/blob/master/R/calculate_capacities.R) free-flow speed and capacity at level of service D and E
based on the [link attributes](Highway-Networks):

  - `FACTYPE`: facility type
  - `LANES`: number of one-way lanes
  - `POST_SPD`: posted speed limitation
  - `ATYPE`: calculated area type, see [above](Network-Setup#area-type).
  
Additionally, the calculation assumes that the terrain is "rolling" throughout the WinFred region.
Capacity at level of service E is used as link capacity for highway assignment in the model.

## Initial skims

As the last step in network setup, the WinFred model computes initial travel time
and distance skims based on the free-flow speed determined [above](Network-Setup#link-capacity-calculations). These speeds are used in the initial trip distribution and mode choice models, before model [feedback](Feedback).
