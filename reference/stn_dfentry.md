# Get a listening station's database entry as a single row dataframe from the stations database

Station entry is retrieved for a unique combination of station KEY
*'mykey'* and SRC *'mysrc'*. brdstns package.

## Usage

``` r
stn_dfentry(mykey, mysrc, stnsf = "", mssgs = TRUE)
```

## Arguments

- mykey:

  station key which is used to pull the full station name from the
  "stations.csv" file. Usually station name or shortened station name.
  See 'stn_station_p()' for details.

- mysrc:

  Station type for data, i.e., "puc", "bw" or "pi

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

- mssgs:

  Boolean determining if station information is printed to the console.
  The default, when set to *TRUE*, produces a printout, when *FALSE* it
  does not.

## Value

The station entry from *'stations.csv'*

## Examples

``` r
myfile <- system.file("extdata/stations.csv", package = "brdstns")
stn_dfentry("Munn","pi",stnsf=myfile)
#> 'data.frame':    1 obs. of  15 variables:
#>  $ Stn_key  : chr "Munn"
#>  $ Station  : chr "Munn"
#>  $ Src      : chr "pi"
#>  $ id       : int 1
#>  $ Lat      : num 42
#>  $ Lon      : num -93.7
#>  $ GeoF     : num 0.1
#>  $ Sublocs  : logi FALSE
#>  $ TZone    : chr "America/Chicago"
#>  $ dtFirst  : chr "2024-02-28"
#>  $ dtLast   : chr "2026-12-02"
#>  $ State    : chr "Iowa"
#>  $ Country  : chr "United States"
#>  $ Continent: chr "North America"
#>  $ Bw_name  : chr NA
stn_dfentry("Munn","pp",stnsf=myfile)
#> Warning: A station with KEY of "Munn" and a source of "pp" was not found in the stations database
```
