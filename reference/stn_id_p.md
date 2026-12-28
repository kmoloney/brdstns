# Get the ID value for a bird listening station from the stations database using a parameter list as an argument

A station's ID is pulled from *'stations.csv'*, the stations database
file, using a parameter list as the argument. Required parameters in the
list for this function are the stations KEY value *'mykey'* and its
SOURCE *'mysrc'*

## Usage

``` r
stn_id_p(myparms, mssgs = TRUE)
```

## Arguments

- myparms:

  Parameters setting station and source for other functions using a
  parameter list as an argument

- mssgs:

  Boolean determining if station information is printed to the console.
  The default, when set to *TRUE*, produces a printout, when *False* it
  does not.

## Value

Station ID

## See also

- [`stn_id()`](https://kmoloney.github.io/brdstns/reference/stn_id.md)
  same function using explicit arguments instead of using parameter list
  argument

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
  for information on the structure of the parameter list file

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p("Munn","pi",mystnsf=myfile)
stn_id_p(myparms)
#> The ID for the station with a KEY of "Munn" and a SRC of "pi" is 1
```
