# Check if station entry exists in stations' database using a parameter list as an argument

Tests for station's existence in *'stations.csv'* based on a specific
combination of a station's key *'mykey'* and source *'mysrc'* values. It
is a wrapper for the *'stns_stn_chk()'* fucntion that doesn't use a
parmeter list as an argument.

## Usage

``` r
stns_stn_chk_p(myparms, stnsf = "")
```

## Arguments

- myparms:

  List of parameter values to determine if a specific station is in
  *'stations.csv'* the stations database file. Necessary parameter
  values are a station's key value *'mykey'* and source *'mysrc'*.

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

## Value

Logical TRUE if entry exists in 'stations.csv' database and FALSE if
doesn't.

## See also

- [`stns_stn_chk()`](https://kmoloney.github.io/brdstns/reference/stns_stn_chk.md)
  is the same function using simple arguments instead of a list of
  parameters.

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
  for information on the parameter list ('myparms') argument

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on the variables in the stations database file.

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
myparms<-stns_p("Cedar","puc")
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
stns_stn_chk_p(myparms,stnsf=myfile)
#> [1] TRUE
myparms$mykey="XXX"
stns_stn_chk_p(myparms,stnsf=myfile)
#> [1] FALSE
```
