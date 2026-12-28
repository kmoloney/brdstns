# Set Lat/Lon Coordinates for a listening station

Changes Lat/Lon coordinates for a listening station in the
"stations.csv" stations' database and saves the results to disk.

## Usage

``` r
stn_coord_set(
  mykey,
  mysrc,
  mylat = -200,
  mylon = -200,
  stnsf = "",
  mssgs = TRUE,
  mychoice = 0
)
```

## Arguments

- mykey:

  A `character` vector providing a short name for a specific physical
  bird listening station. Used as a KEY value for the '*stations.csv*'
  database file in conjunction with the '*mysrc*' value.

- mysrc:

  A `character` vector providing a station type for data, i.e., "puc",
  "bw" or "pi". Used as a KEY value for the '*stations.csv*' database
  file in conjunction with the '*mykey*' value.

- mylat:

  A `numeric` containing the updated latitude for a bird listening
  station. Values must between -90 and 90 degrees, inclusive. The
  default value of `-200` will prevent updating `Lat`.

- mylon:

  A `numeric` containing the updated longitude for a bird listening
  station. Values must between -180 and 180 degrees, inclusive. The
  default value of `-200` will prevent updating `Lon`.

- stnsf:

  A `character` vector of the path to the stations' database. The
  default is "Aviary/brddat/stations.csv". See
  [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for more information.

- mssgs:

  A `boolean` variable determining if function messages are printed to
  the console. The default value is `TRUE`.

- mychoice:

  An `integer` used to set an *a priori* response to the function's
  YES/NO menu regarding whether the current station's Lat/Lon values
  should be overwritten on disk. A value of `0` will trigger the console
  menu. A value of `1` will give the response of YES to the menu
  dialogue and will save the updated Lat/Lon values to the listening
  stations' database file "stations.csv". Any other value will prevent
  the original "stations.csv" file from being overwritten.

## Value

Table of before and after Latitudes and Longitudes.

## Examples

``` r
stn_coord_set("Munn","pi",mylat=32,mychoice=2)
#> 
#> Updated coordinates for "Munn" with a data source of "pi"
#> 
#> Status        Lat        Lon
#> -------  --------  ---------
#> Before    42.0253   -93.6747
#> After     32.0000   -93.6747
#> 
#> [1] "Updated Lat/Lon coordinates not saved."
stn_coord_set("Munn","pi",mylat=32,mychoice=1)
#> 
#> Updated coordinates for "Munn" with a data source of "pi"
#> 
#> Status        Lat        Lon
#> -------  --------  ---------
#> Before    42.0253   -93.6747
#> After     32.0000   -93.6747
#> 
#> Original "stations.csv" file saved as "stations_backup.csv"
```
