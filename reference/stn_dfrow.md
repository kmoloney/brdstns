# Get the row number of a listening station in the stations database

Retrieves the row of a station's from the stations data base file

## Usage

``` r
stn_dfrow(mykey, mysrc, stnsf = "")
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

Row number of the station in the stations database file "stations.csv"

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
print(stn_dfrow("Munn","bw",stnsf=myfile))
#> [1] 2
```
