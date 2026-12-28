# Download, format and add bird listening station information using the GraphQL API for "puc" and "bw" stations.

Downloads bird listening station data from birdweather.com using the
[GraphQL API](https://app.birdweather.com/api/index.html) and formats it
for "stations.csv" database. The
[`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)
function should be used for saving this information to the
"stations.csv" database.

## Usage

``` r
stn_new_gql(mykey, mysrc, myid, mystation = "", stnsf = "")
```

## Arguments

- mykey:

  A `character` vector providing a short name for a specific physical
  bird listening station. Used as a KEY value for the '*stations.csv*'
  database file in conjunction with the '*mysrc*' value.

- mysrc:

  station type for data, i.e., "puc", "bw" or "pi" Used as a KEY value
  for the '*stations.csv*' database file in conjunction with the
  '*mykey*' value.

- myid:

  An `integer` that is a unique id number for a specific physical bird
  listening station. The ID number can be obtained from the
  [birdweather.com](https://app.birdweather.com) website.

- mystation:

  A `character` vector providing a full name for the station if it
  differs from '`myparms$mykey`'

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See
  [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
  for more information

## Value

Downloaded station information in "stations.csv" format

## See also

- [`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)
  for adding a station to the "stations.csv" database.

- 

## Examples

``` r
stn_new_gql("Munn","bw",3327)->newstation
str(newstation)
#> 'data.frame':    1 obs. of  15 variables:
#>  $ Stn_key  : chr "Munn"
#>  $ Station  : chr "Munn_Woods"
#>  $ Src      : chr "bw"
#>  $ id       : int 3327
#>  $ Lat      : num 42
#>  $ Lon      : num -93.7
#>  $ GeoF     : num 0.1
#>  $ Sublocs  : logi FALSE
#>  $ TZone    : chr "America/Chicago"
#>  $ dtFirst  : chr "2024-03-11"
#>  $ dtLast   : chr "2026-12-28"
#>  $ State    : chr "Iowa"
#>  $ Country  : chr "United States"
#>  $ Continent: chr "North America"
#>  $ Bw_name  : chr "BirdNET-Pi - Munn Woods"
```
