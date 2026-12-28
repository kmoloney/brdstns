# Gets Lat/Lon coordinates for a listening station

Gets coordinates for a bird listening station from the "stations.csv"
filed and returns them as a list.

## Usage

``` r
stn_coord(mykey, mysrc, stnsf = "")
```

## Arguments

- mykey:

  A `character` vector providing a short name for a specific physical
  bird listening station. Used as a KEY value for database searches.

- mysrc:

  A short `character` vector of the data source type being used.
  *Possible values are:*

  - `"pi"`: Data from a BirdNET-PI station obtained from its on-board
    SQLite database file by using the SQLite functions in this package.

  - `"puc"`: Data from a PUC device obtained by download using the
    GraphQL API functions in this package.

  - `"bw"`: Data from a BirdNET-PI station obtained by download using
    the GraphQL API code functions in this package.

- stnsf:

  A `character` vector of the path to the stations' database. The
  default is "Aviary/brddat/stations.csv". See
  [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for more information.

## Value

A `dataframe(mykey,mysrc,Lat,Lon)`

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
print(stn_coord("Munn","pi",stnsf=myfile))
#>    Key Src     Lat      Lon
#> 1 Munn  pi 42.0253 -93.6747
```
