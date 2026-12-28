# Get the last detection date for a bird listening station listed in the stations database

The last date is initially obtained from the information available at
the time of adding the station. It will be updated when data is
downloaded from a later date.

## Usage

``` r
stn_dtLast(mykey, mysrc, stnsf = "", mssgs = FALSE)
```

## Arguments

- mykey:

  mykey A `character` vector providing a short name for a specific
  physical bird listening station. Used as a KEY value for database
  searches.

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

- mssgs:

  A `boolean` variable determining if function messages are printed to
  the console. The default value is FALSE.

## Value

A `character` vector of a date in ISO 8601 date format, e.g.,
"2024-03-10"

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
stn_dtLast("Munn","pi",stnsf=myfile,mssgs=TRUE)
#> "2026-12-02" is the last detection date for the station "Munn" with a data source of "pi"
```
