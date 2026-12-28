# Get the ID value for a bird listening station from the stations database using indivdual arguments

A station's ID is pulled from *'stations.csv'*, the stations database
file, using the station's KEY *'mykey'* and SOURCE *'mysrc'* values.

## Usage

``` r
stn_id(mykey, mysrc, stnsf = "", mssgs = TRUE)
```

## Arguments

- mykey:

  station key which is used to pull the full station name from the
  "stations.csv" file. Usually station name or shortened station name.
  See 'stn_station_p()' for details.

- mysrc:

  Station type for data, i.e., "puc", "bw" or "pi

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

- mssgs:

  Boolean determining if station information is printed to the console.
  The default, when set to *TRUE*, produces a printout, when *False* it
  does not.

## Value

Station ID

## See also

- [`stn_id_p()`](https://kmoloney.github.io/brdstns/reference/stn_id_p.md)
  the same bacic function using a parameter list argument instead of
  individual parameters as arguments

## Examples

``` r
stn_id("Munn","pi")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] 0
```
