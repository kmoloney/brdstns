# Check if station KEY exists

Check to see if a specific station key exists in the *'stations.csv'*
database file

## Usage

``` r
stns_stnkey_chk(mykey, stnsf = "")
```

## Arguments

- mykey:

  Stn_key to check in the *'stations.csv'* database file. See
  *'stns_db()'* for more information.

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See *'stns_p()'* for more
  information

## Value

Boolean

## See also

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on structure of stations database file.

## Examples

``` r
stns_stnkey_chk("Munn")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] FALSE
stns_stnkey_chk("XXX")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] FALSE
```
