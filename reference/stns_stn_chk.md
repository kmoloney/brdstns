# Check if station entry exists in stations' database using individual arguments

Tests for station's existence in *'stations.csv'* based on a specific
combination of a station's key *'mykey'* and source *'mysrc'* values.

## Usage

``` r
stns_stn_chk(mykey, mysrc, stnsf = "")
```

## Arguments

- mykey:

  station key which is a short name used to identify a specific bird
  song listening station.

- mysrc:

  station source which is source providing a bird listening station's
  downloaded data. This can be "puc","bw" or "pi".

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

## Value

Logical TRUE if entry exists in 'stations.csv' database and FALSE if
doesn't.

## See also

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
  for information on the parameter list ('myparms') argument

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on the variables in the stations database file.

- [`stns_stn_chk_p()`](https://kmoloney.github.io/brdstns/reference/stns_stn_chk_p.md)
  which provides a wrapper for this function using a parameter list as
  an argument.

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
stns_stn_chk("Cedar","puc",stnsf=myfile)
#> [1] TRUE
stns_stn_chk("XXX","puc",stnsf=myfile)
#> [1] FALSE
stns_stn_chk("Cedar","XXX",stnsf=myfile)
#> [1] FALSE
stns_stn_chk("Cedar","puc",stnsf="XXX")
#> [1] "Station file XXX was not found"
#> [1] FALSE
```
