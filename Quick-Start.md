This page is designed to provide a step-by-step guide to installing, setting up, and running the WinFred model. Detailed rationale for steps is available in the pages in Section 1.

## Installation
In this section you will download the source files for the model and set up your computer to run the model.

  1. Go to the model releases page at <https://github.com/pbsag/winfred/releases>
  
  ![](images/releases.png)
  
  2. Download the `Source Code (zip)` for the *Latest release* of the model.
  3. Extract the downloaded zip file (`winfred-$(version).zip`) to where you will run the model. A common location is `C:\projects`. If using the Windows extract utility, right-click on the zip file and extract to `C:\projects`, as shown below. 
  
  ![](images/extract_zip.png) 
  
  This will create a new folder, `C:\project\winfred-$(version)`, which we will call the *model folder*, or `model\`. *Note that you may install the model to any file path that you may write to and that has enough space, though the images in this page use `C:\projects\winfred-$(0.1.4)` as `model`*.
  4. Return to the [releases page](https://github.com/pbsag/winfred/releases) and download the `R.zip` file, which contains the R installation and libraries for the WinFred model.
  5. Move the downloaded `R.zip` file to `model/R/R.zip`, and overwrite the dummy file that is already there (see the [installation](Installation/###git-lfs) page for details). 
  6. Extract the contents of `R.zip` to `model/R`. This should leave you with new `model/R/R-3.2.2` folder, as shown below. ![](images/r_dir.png)
  
  ![](images/r_dir.png)
  
The model is now installed on your system.

## Running the Base Scenario
In this section you will open the model catalog and run a base scenario.

  1. Double-click on the model catalog at `model/roanoke.cat`  to open the model
  in Cube. *If `.cat` files are not already mapped to Cube, Windows will give
  you the opportunity to select Cube as the application to open this file.* 
  
  ![](images/landing_dir.png) 
  
  2. Cube will probably warn you that your application path (`model` directory)
  has changed. Press `Yes` to update your paths, and then dismiss the warning
  about tokens that will not be changed. 
  
  ![](images/change_paths.png) 
  
  ![](images/change_tokens.png)
  
  
  3. You will see the WinFred model open to the base scenario. To run the
  scenario, click the `Run...` button highlighted below. 
  ![](images/cube_open.png)
  
  4. The `Run Application` dialog will launch, inviting you to specify scenario options. For now, click `OK`. 
  
  ![](images/run_application.png) 
  
  5. Dismiss the warning that some files could not be found (they will be created) 
  
  ![](images/batch_existence.png)
  
  6. Press `OK` to start the run file. 
  
  ![](images/final_confirm.png) 
  
While the model is running, there will be a progress window that shows which step the model is currently on. The model takes approximately 20 minutes to complete.

![](images/run_window.png) 

### Setting up and Running a New Scenario
In this section you will create a new scenario and prepare it to run.

  1. Go to the `Scenario` tab at the top of the cube application, and either add a child scenario or append/insert a sibling scenario.<br/>
  
  ![](images/new_scenario.png)
  
  2. A dialog will appear inviting you to describe the scenario. Enter a description that will be useful to you and those coming after you.
  
  ![](images/describe_scenario.png)
  
  3. Another dialog will appear, inviting you to run the scenario. At this point, click `Close`, because you have not set up the input files.
  
  4. Place the input files into `model/Base/{Scenario}/Input/`. Cube will create the `model/Base/{Scenario}` folder, but you must assemble the input files. 
  
  5. Run the scenario following steps 3-6 in the base scenario instructions above.

For detailed information on how to manage a scenario, see the [Catalog and Scenario documentation](Catalog-and-Scenarios).

## Seeing Input and Output Files  

There are three ways to view the input and output files from the model.

  - Using the Application Manager
  - From the `Data` tab of the Cube catalog
  - Directly within Windows Explorer

Which method you use will depend on your individual preferences and the context you are working in. A full discussion is beyond the scope of this wiki, but a video showing the three basic methods is linked below (video on YouTube).

[![](images/youtube_screen.png)](https://youtu.be/Npw-jf19wak)
