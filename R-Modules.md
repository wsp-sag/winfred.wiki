Cube's proprietary scripting language – *Voyager* – is not well-suited to certain data analysis and processing tasks. As a result, two modules in the WinFred model are written in R:

  - Highway capacity calculation: [`calculate_capacities.R`](https://github.com/pbsag/winfred/tree/master/R/calculate_capacities.R)
  - Household classification model:  [`classification.R`](https://github.com/pbsag/winfred/tree/master/R/classification.R)

A full distribution of R version 3.2.2 is included as part of the WinFred model files. Additionally, there is a distribution of the appropriate version of Rtools for compiling development versions of R libraries. In general it will not be necessary for users to build these libraries, as they are already installed in the R distribution.

A template for how Cube calls R programs is the highway capacity calculation [`calculate_capacities.R`](https://github.com/pbsag/winfred/tree/master/R/calculate_capacities.R). In Cube, this appears in the *Network Processing* application, shown below:

![Network Processing application](images/network_app.png)

The voyager script at step 2 (below) assembles inputs based on the catalog key values, creates a batch script with inputs to the R program, and runs the script.

```s
;FILEO PRINTO[1] = "{SCENARIO_DIR}\OUTPUT\LINK_CAPACITY.PRN"
; Do not change filenames or add or remove FILEI/FILEO statements using an editor. Use Cube/Application Manager.

; **NOTE THAT PILOT PROGRAMS TAKE NO INPUTS OR OUTPUTS IN THE APPLICATION MANAGER**
; set location of R executable
Rexe = '{CATALOG_DIR}\R\R-3.2.2\bin\Rscript.exe'

; set location of R script that runs the classification step
Rscript = '{CATALOG_DIR}\R\calculate_capacities.R'

; Collect arguments for R script.
link_file = '{SCENARIO_DIR}\Output\link_atype{Year}{Alternative}.DBF'
output_file = '{SCENARIO_DIR}\Output\link_capacities{Year}{Alternative}.DBF'

; Write batch file to run R model
PRINT LIST= Rexe ' ' Rscript ' ' link_file ' ' output_file,
 FILE = "{CATALOG_DIR}\CUBE\LINK_CALC.BAT"
  
; Duplicate command in print file
;PRINT LIST= Rexe ' ' Rscript ' ' input_se_file ' ' output_file,
; PRINTO = 1

; Run batch file from command line
*{CATALOG_DIR}\CUBE\LINK_CALC.BAT

```

The application manager does not show input or output files for `PILOT` modules, but the execution order defined between each step indicates that the link capacities are calculated between the *Area Type* application and the *Network* step.
