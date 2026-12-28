# Set the last date recorded for a listening station in the stations database

Changes the last date available for a listening station in the
"stations.csv" stations' database and saves the results to disk. See
[stns_db](https://kmoloney.github.io/brdstns/reference/stns_db.md) for
more information.

## Usage

``` r
stn_dtLast_set(mykey, mysrc, mydtLast, stnsf = "", mssgs = TRUE, mychoice = 0)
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

- mydtLast:

  A `date` that is the latest date in the "stations.csv" file for the
  station.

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
stn_dtLast_set("Munn","pi",mydtLast="2026-12-14",mychoice=1)
#> 
#> Updated geofence for "Munn" with a data source of "pi"
#> 
#> Status   dtLast     
#> -------  -----------
#> Before   2026-12-02 
#> After    2026-12-14 
#> 
#> Original "stations.csv" file saved as "stations_backup.csv"
stn_dtLast_set("Munn","pi",mydtLast="2026-12-14",mychoice=2)
#> 
#> Updated geofence for "Munn" with a data source of "pi"
#> 
#> Status   dtLast     
#> -------  -----------
#> Before   2026-12-14 
#> After    2026-12-14 
#> 
#> [1] "Updated last date not saved."
#> [1] 0
stn_dtLast_set("Munn","pi",mydtLast="1926-12-14",mychoice=1)
#> 
#> "The last date to be entered into the stations' database 
#> is not greater than the first date recorded by the station."
#> [1] 0
```
