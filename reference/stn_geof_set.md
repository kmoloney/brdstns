# Set the geofence value for a listening station in the stations database

Changes the GeoF value for a listening station in the "stations.csv"
stations' database and saves the results to disk. See
[stns_db](https://kmoloney.github.io/brdstns/reference/stns_db.md) for
more information.

## Usage

``` r
stn_geof_set(mykey, mysrc, mygeof = -2, stnsf = "", mssgs = TRUE, mychoice = 0)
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

- mygeof:

  A `numeric` that defines a rectangular geofence around the (Lat,Lon)
  pair for a station.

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
  YES/NO menu regarding whether the current station's GeoF value should
  be overwritten on disk. A value of `0` will trigger the console menu.
  A value of `1` will give the response of YES to the menu dialogue and
  will save the updated Lat/Lon values to the listening stations'
  database file "stations.csv". Any other value will prevent the
  original "stations.csv" file from being overwritten.

## Value

Report of GeoF change as a dataframe

## Examples

``` r
stn_geof_set("Munn","pi",mygeof=0.2,mychoice=2)
#> 
#> Updated geofence for "Munn" with a data source of "pi"
#> 
#> Status    GeoF
#> -------  -----
#> Before     0.1
#> After      0.2
#> 
#> [1] "Updated Geofence not saved."
#> [1] 0
stn_geof_set("Munn","pi",mygeof=0.2,mychoice=1)
#> 
#> Updated geofence for "Munn" with a data source of "pi"
#> 
#> Status    GeoF
#> -------  -----
#> Before     0.1
#> After      0.2
#> 
#> Original "stations.csv" file saved as "stations_backup.csv"
```
