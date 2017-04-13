Three networks are coded in WinFred model:

   - `2015A` A 2015 base year network
   - `2040NB` A 2040 future year no build network: `2015 base` network *plus* `Existing + Committed` projects
   - `2040B` A 2040 future year build network: `2040 no build` network *plus* `Long-range Plan` projects

Network change is controlled by catalogkeys. To change networks, simply edit:
   - `Year` Identifies the year of the network. This key is written to several output files.
   - `Alternative` Identifies particular network alternatives where many input files are shared. This key is also written to output files.


Below is an example of getting a 2040 Build network.

[[https://raw.githubusercontent.com/wiki/pbsag/winfred/images/2040b.PNG]]


Note that
*Any edits made in the CUBE Network Window (Viper) to a CUBE network will not be carried over to the Geodatabaseand/or ArcGIS.*
