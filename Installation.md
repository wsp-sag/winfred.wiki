This page describes how to retrieve the model files and how to open the model
for the first time.

## System Requirements
The model was developed on the following platform, and has not been tested on others.

  - Windows 7 64-bit operating system
  - Cube Version 6.1.1

## Retrieving the Model Files
The WinFred model files are distributed and improved using [GitHub](https://training.github.com/classes/introduction/).

GitHub has two types of repositories: public and private. Code on public
repositories may be downloaded by anyone, and any GitHub user can file issues or
follow discussions related to the model software. Code in private repositories
is only accessible by specific GitHub members who have been given access.
At this point the WinFred model is stored in a private repository. To access the
model code and files, contact [Xin Wang](mailto://xin.wang@vdot.virginia.gov).

There are two methods of retrieving the WinFred model files:

  1. The [Releases](https://github.com/pbsag/winfred/releases) page contains
  versions of the model at specific points of completion, and users can download
  the model at those points. See the note about `git lfs` below.
  2. Users may clone the entire repository and its history directly from GitHub
  using [`git`](https://git-scm.com/download/win). Open the `git-bash`
  application, navigate to the folder where you wish to install the model, and
  enter

  ```sh
  git clone https://github.com/pbsag/winfred
  ```

  Because the repository is currently private, you may be prompted for your
  GitHub user name and password.

## Opening the Model
The top-level model directory is shown below.

![Top-level folder](images/landing_dir.png)

The top-level files are as follows:

  - `Base`: Inputs for base scenarios, and where outputs will be written. More details on this folder are on [the catalog and scenarios](Catalog-and-Scenarios) page.
  - `_extra`: Files that are not necessary to run the model, but that are kept in the repository for convenience.
  - `CUBE`: Model application and script files.
  - `Params`: Calibrated parameters for the sub-models. In general, users will not use this folder, but details on individual files are on each sub-model's individual manual page.
  - `R`: R executable and script files. More details on this folder are on the [R modules](R-Modules) page.
  - `Report`: Report templates for default Cube report files.
  - `README.md`: A top-level README file written in Markdown, visible on the GitHub project home page.
  - `roanoke.cat`: The CUBE catalog file.

To begin using the model, double-click on `roanoke.cat`. Alternatively, you may
open the catalog by navigating to it from the CUBE open file dialog.

When you open the model catalog in Cube for the first time, Cube will invite
you to update the paths in the model source files. This is not a problem, but
can be avoided by installing the model to `C:\projects\roanoke\`, which
matches the path used in development.

### git-lfs
The model files [include a complete R installation](R-Modules.md). Rather than
track the 18,000 individual files that come with R, the installation is zipped
in the repository at
[`R/R.zip`](https://github.com/pbsag/winfred/blob/master/R/R.zip). This file is
too large to be stored on GitHub, however, so we use
[`git-lfs`](https://git-lfs.github.com).

Users who choose option 1 above will therefore need to download the R
installation separately with the
[release](https://github.com/pbsag/winfred/releases) source code, and place it in
the `R/` directory. Users who choose option 2 will need to install `git-lfs`
prior to cloning the repository.

Both users will need to unzip the `R/R.zip` directory. The folder should look like this:

![`R/` directory after unzipping.](images/r_dir.png)

As a note, `git-lfs` will try to use a credential manager that may be disabled
in some institutional environments. If you encounter an error such as
```sh
error: external filter git-lfs smudge %f failed 2
error: external filter git-lfs smudge %f failed
fatal: "REPO/URL/": smudge filter lfs failed
```
it may be that `git-lfs` cannot find the proper GitHub credentials. This problem
can often be resolved by cloning the repository using your GitHub username in
the URL:
```sh
git clone https://username@github.com/pbsag/winfred
```
