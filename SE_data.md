The WinFred model uses socioeconomic tables defined by the MPO. The starting
variables are shown in the table below.

| variable| 2015 total| definition                         |
|:--------|----------:|:-----------------------------------|
|N, Z     |           | TAZ ID                             |
|DISTRICT |           | District                           |
|COUNTY   |           | County TAZ is located in           |
|ACRES    |           | Acres in TAZ                       |
|POP      |     106316|Population (in households)          |
|HH       |      39889|Households                          |
|WORK     |      52973|Workers                             |
|VEH      |      79832|Vehicles                            |
|EMP      |      55796|Employment                          |
|EMP_NOSG |      50255|Employment minus Special Generators |
|SCHOOL   |      17301|K-12 Students                       |
|IND      |      17511|Industrial employment               |
|RET      |       5040|Retail employment                   |
|HTRET    |       4330|High traffic retail employment      |
|SER      |      20682|Service employment                  |
|OFF      |       2692|Office employment                   |
|SG_RET   |       2746|Special generator: retail           |
|SG_AIR   |          0|Special generator: air              |
|SG_COL   |        995|Special generator: college          |
|SG_HOS   |       1800|Special generator: hospital         |
|SG_NAME  |           |Name of the special generator       |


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
modified: `N`, `Z`, `COUNTY`, `ACRES`.

The other fields in this table are codependent; if an analyst increases the
population he/she also must increase the number of households, workers, and
vehicles. Otherwise, the analyst will be adding people who are non-working and
auto-insufficient, which may not have been the intent of the scenario. Scenarios
where the auto sufficiency changes are possible by altering the ratio of
households and people to vehicles.

*Zones that have zero population must also have zero households, workers, and
vehicles. Otherwise the model may crash with divide by zero errors.*

Similarly, the `EMP` column must represent the sum of the employment
sub-categories, and `EMP_NOSG` the sum of the sub-categories without the `SG_*`
categories. Otherwise, there may be inconsistencies in multiple sub-models.
