
The WinFred model uses socioeconomic tables defined by the MPO. The starting
variables are shown in the table below.

|variable | 2012 total|definition                     |
|:--------|----------:|:------------------------------|
|N, Z     |           | TAZ ID                        |
|DISTRICT |           | District                      |
|COUNTY   |           | County TAZ is located in      |
|ACRES    |   158960.2| Acres in TAZ                  |
|POP      |     257292|Population (in households)     |
|HH       |     113015|Households                     |
|WORK     |     126846|Workers                        |
|VEH      |     199984|Vehicles                       |
|EMP      |     134859|Employment                     |
|EMP_NOSG |   124206|Employment minus Special Generators     |
|SCHOOL   |      35388|K-12 Students                  |
|IND      |      21536|Industrial employment          |
|RET      |      22621|Retail employment              |
|HTRET    |      10727|High traffic retail employment |
|SER      |      49504|Service employment             |
|OFF      |      23048|Office employment              |
|SG_RET   |       2711|Special generator: retail      |
|SG_AIR   |        535|Special generator: air         |
|SG_COL   |       1118|Special generator: college     |
|SG_HOS   |       3059|Special generator: hospital    |
|SG_NAME  |           |Name of the special generator  |
|ID       |           |ID for R plotting              |

Note that the `POP` variable represents "population in households." This
excludes "population in group quarters," or people living in prisons, college
dormitories,  monastic institutions, etc. Census statistics typically report
"Total population," and these other two categories separately.

Special generators are regional malls, colleges, and other types of destinations
that likely have special trip attraction patterns, and that are treated
separately in the destination choice model.

### Coding scenarios
For scenarios that test changes in socioeconomic or land use data, analysts must
take care when adjusting these values. The following fields should not be
modified: `N`, `Z`, `COUNTY`, `ACRES`, `ID`.

The other fields in this table are codependent; if an analyst increases the
population she also must increase the number of households, workers, and
vehicles. Otherwise, the analyst will be adding people who are non-working and
auto-insufficient, which may not have been the intent of the scenario. Scenarios
where the auto sufficiency changes are possible by altering the ratio of
households and people to vehicles.

*Zones that have zero population must also have zero households, workers, and
*vehicles. Otherwise the model may crash with divide by zero errors.*

Similarly, the `EMP` column must represent the sum of the employment
sub-categories, and `EMP_NOSG` the sum of the sub-categories without the `SG_*`
categories. Otherwise, there may be inconsistencies in multiple sub-models.
