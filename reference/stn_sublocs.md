# Get the sublocation setting for a listening station using individual arguments

The sublocs setting indicates whether or not a listening station has
detections from multiple locations. \[**Note**: In a future
implementation this will indicate the existence of a locations database
file that will be used to sort downloaded detection data to the
appropriate locations for a station.\]

## Usage

``` r
stn_sublocs(mykey, mysrc, stnsf = "", mssgs = TRUE)
```

## Arguments

- mykey:

  A `character` vector providing a short name for a specific physical
  bird listening station. Used as a KEY value for the '*stations.csv*'
  database file in conjunction with the '*mysrc*' value.

- mysrc:

  A short `character` vector of the data source type for a station. Used
  as a KEY value for the '*stations.csv*' database file in conjunction
  with the '*mykey*' value. *Possible values are:*

  - **"pi"**: A BirdNET-PI station with a data source obtained directly
    from the on-board SQLite database file. This will require read
    access to the SQLite database file.

  - **"bw"**: A BirdNET-PI station with a data source downloaded using
    the GraphQL API code functions in this package.

  - **"puc"**: A PUC station with a data source downloaded using the
    GraphQL API functions in this package.

- stnsf:

  A `character` vector of the path to the stations' database. The
  default is "Aviary/brddat/stations.csv". See
  [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for more information.

- mssgs:

  A `boolean` variable determining if function messages are printed to
  the console. The default value is TRUE.

## Value

A `boolean` variable for 'Sublocs' for the station with KEY of `mykey`
and SRC of `mysrc`

## Examples

``` r
mystns=system.file("extdata/stations.csv", package = "brdstns")
stn_sublocs("Munn","pi",mssgs=TRUE,stnsf=mystns)->myLocs
#> The sublocs setting for the station "Munn" with a data source of "pi" is: FALSE
myLocs
#> [1] FALSE
#---
#-- no screen output
stn_sublocs("Munn","pi",stnsf=mystns)
#> The sublocs setting for the station "Munn" with a data source of "pi" is: FALSE
```
