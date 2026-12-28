# Download, format and add bird listening station information from an SQLite database for a "pi" station.

Download, format and add bird listening station information from an
SQLite database for a "pi" station.

## Usage

``` r
stn_new_sql(mykey, mysrc, mystation = "", stnsf = "", myfile = "")
```

## Arguments

- mykey:

  station key which is used to pull the full station name from the
  "stations.csv" file. Usually station name or shortened station name.
  See 'stn_station_p()' for details.

- mysrc:

  station type for data, i.e., "puc", "bw" or "pi"

- mystation:

  Full name of station. Default is ' *mystation*="" ' which sets full
  name of station to *mykey*

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

- myfile:

  File path of database to load.

## Value

Dataframe of one row containing station description based on the
station's SQLite database information.

## Examples

``` r
myname=system.file("extdata/Munn-example.db", package = "brdstns")
mystn=system.file("extdata/stations.csv", package = "brdstns")
stn_new_sql("Munn","pi",mystation="Munn",stnsf=mystn,myfile=myname)->newstn
str(newstn)
#> 'data.frame':    1 obs. of  15 variables:
#>  $ Stn_key  : chr "Munn"
#>  $ Station  : chr "Munn"
#>  $ Src      : chr "pi"
#>  $ id       : num 2
#>  $ Lat      : num 42
#>  $ Lon      : num -93.7
#>  $ GeoF     : num 0.1
#>  $ Sublocs  : logi FALSE
#>  $ TZone    : chr "America/Chicago"
#>  $ dtFirst  : chr "2024-02-28"
#>  $ dtLast   : chr "2024-02-29"
#>  $ State    : chr "Iowa"
#>  $ Country  : chr "United States"
#>  $ Continent: chr "North America"
#>  $ Bw_name  : logi NA
```
