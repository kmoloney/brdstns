# Set path and filename to stations database file

Sets and returns the path to the stations database file. The default
path is *'Aviary/brddat/stations.csv'*.

## Usage

``` r
stns_fp(stnsf = "", root = "")
```

## Arguments

- stnsf:

  User chosen path to stations database file. The default file path is
  *"Aviary/brddat/staions.csv"*. See 'stns_p()' for more information

- root:

  User chosen root for the stations database file. It produces the path
  path *'**root**/brddat/staions.csv'*

## Value

Path to stations database file.

## See also

[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)

## Examples

``` r
stns_fp()
#> [1] "Aviary/brddat/stations.csv"
stns_fp(root="data")
#> [1] "data/brddat/stations.csv"
stns_fp(stnsf="newdata/brddat/stations.csv")
#> [1] "newdata/brddat/stations.csv"
```
