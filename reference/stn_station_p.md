# Get the full listening station name from the stations database using a parameter list as the argument

Extracts a full station name from a locally stored "station.csv"
database file using values for the key ('*Stn_key*') and src ('*Src*')
associated with the unique station

## Usage

``` r
stn_station_p(myparms, stnsf = "")
```

## Arguments

- myparms:

  List containing station parameters set with 'bw_parmlist()'

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

## Value

Full station name: the '*Station*' variable in the 'stations.csv'
database

## See also

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on the variables in the stations database file.

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
  for information on the parameter list ('myparms') argument

- [`stn_station()`](https://kmoloney.github.io/brdstns/reference/stn_station.md)
  which produces the same output as *'stn_station_p()'* but does not use
  a parameter list as an argument

## Examples

``` r
##----------------------------
##---- set up parameters for function call
##----------------------------
mystns=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p("Cedar","puc")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
str(myparms)
#> List of 9
#>  $ mykey  : chr "Cedar"
#>  $ mysrc  : chr "puc"
#>  $ myid   : num 0
#>  $ myyr   : num 0
#>  $ mymo   : num 0
#>  $ brdfrm : NULL
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "Aviary/brddat/stations.csv"
#>  $ ltype  : chr "stns"
##----------------------------
##---- station entry found in stations database
##----------------------------
stn_station_p(myparms,stnsf=mystns)
#> [1] "Cedar_Cottage"
##----------------------------
##---- The stations database file is not found
##----------------------------
stn_station_p(myparms,stnsf="dummy")
#> [1] Station file 'dummy' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] "Cedar"
##----------------------------
##---- station entry not found in stations database
##----------------------------
myparms=stns_p("Cedars","puc")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
stn_station_p(myparms,stnsf=mystns)
#> [1] "Station not found in stations file '/home/runner/work/_temp/Library/brdstns/extdata/stations.csv'"
#> [1] Setting station name to "Cedars" using 'myparms$Stn_key' 
#> [1] "Cedars"
```
