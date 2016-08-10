The WinFred model includes a feedback loop, where congested travel time skims
leaving the [highway assignment](Highway-Assignment) module are passed back into
the  [trip distribution](Trip-Distribution) and [mode choice](Mode-Choice)
modules. This allows for trips to potentially select different destinations or
modes of travel if the highway path to their first choice destination is too
congested.

![Modules within feedback loop.](images/feedback.png)
