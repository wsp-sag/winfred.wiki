## Trn_{PK, OP}.dbf

The following fields are written to the transit assignment output.

| Field    | Description                                               |
|----------|-----------------------------------------------------------|
| A        |	A node                                                   |
| B        |	B Node                                                   |
| MODE     |	Transit Mode (21: Local Bus, 22: Premium Bus)            |
| OPERATOR |	Transit Operator (refer CUBE user guide for more details)|
| NAME     |	Route Name                                               |
| LONGNAME |	Route Long Name                                          |
| DIST     |	Transit segment distance between two transit nodes       |
| TIME     |	Transit segment time between two transit nodes           |
| LINKSEQ  |	Transit Segment distance between two transit nodes       |
| HEADWAY_2|	Headway by time period (1: Peak, 2: Off-peak)            |
| STOPA    |	STOP node A                                              |
| STOPB    |	STOP node B                                              |
| VOL      |	Transit volume on the section between nodes A & B        |
| ONA      |	Transit boardings at STOP A                              |
| OFFA     |	Transit alightings at STOP A                             |
| ONB      |	Transit boardings at STOP B                              |
| OFFB     |	Transit alightings at STOP B                             |
| REV_VOL  |	Transit volume on the section between nodes B & A        |
| REV_ONA  |	Transit boardings at STOP A (for reverse direction)      |
| REV_OFFA |	Transit alightings at STOP A (for reverse direction)     |
| REV_ONB  |	Transit boardings at STOP B (for reverse direction)      |
| REV_OFFB |	Transit alightings at STOP B (for reverse direction)     |
