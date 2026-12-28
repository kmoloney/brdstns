# Get the geofence value for a listening station from the stations database

Get the geofence value for a listening station from the stations
database

## Usage

``` r
stn_geof(mykey, mysrc, stnsf = "", mssgs = FALSE)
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

- mssgs:

  A `boolean` variable determining if function messages are printed to
  the console. The default value is FALSE.

## Value

The geof value for the station

## Examples

``` r
mystns=system.file("extdata/stations.csv", package = "brdstns")
stn_geof("Munn","pi",mystns,mssgs=TRUE)
#> The geofence setting for the station "Munn" with a data source of "pi" is: 0.1

```
