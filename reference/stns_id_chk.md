# Check if station ID exists in the stations database

Check to see if a specific station ID exists in the *'stations.csv'*
database file

## Usage

``` r
stns_id_chk(myid, stnsf = "")
```

## Arguments

- myid:

  Station ID to check

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See *'stns_p()'* for more
  information

## Value

Boolean - TRUE if *'myid'* is found in the stations database file, FALSE
if not.

## See also

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on structure of stations database file.

## Examples

``` r
stns_id_chk(1)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] FALSE
stns_id_chk(-10)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] FALSE
```
