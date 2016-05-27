
We encourage BioPerl developers to add command-line interface to their BioPerl methods by using bp-utils.
To do so, please contact Weigang Qiu, City University of New York, Hunter College  (weigang@genectr.hunter.cuny.edu)

* For each new method, first pick a long option (--option) and (optionally) a one-letter short (-x) option
* Add one line to the POD Synopsis
* Add to the POD Usage. Note that POD usages are ordered by short names alphabatically
* Add a subroutine to the script itself. Note that subroutines are ordered according to POD usage (alphatically by short names)
* Add a test command to the testing file (add a test file if necessary)
