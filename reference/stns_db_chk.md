# Check if stations database file exists

Checks to determine if the stations database file exists. Default is to
check *'Aviary/brddat/stations.csv'*

## Usage

``` r
stns_db_chk(stnsf = "")
```

## Arguments

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

## Value

Boolean TRUE if the station is found, FALSE if not.

## See also

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on structure of stations database file.

## Examples

``` r
stns_db_chk()
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] FALSE
stns_db_chk(stnsf="data/brddat/stations.csv")
#> [1] "Station file data/brddat/stations.csv was not found"
#> [1] FALSE
stns_db_chk("xx")
#> [1] "Station file xx was not found"
#> [1] FALSE
```
