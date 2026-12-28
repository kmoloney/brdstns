# Get the full listening station name from the stations database using individual arguments

Extracts a full station name from a locally stored "station.csv"
database file using values for the key ('*Stn_key*') and src ('*Src*')
associated with the unique station

## Usage

``` r
stn_station(mykey, mysrc, myroot = "", stnsf = "")
```

## Arguments

- mykey:

  Short station name ('Stn_key' in stations database)

- mysrc:

  Station src which can be "puc", "bw" or "pi"

- myroot:

  Root directory below which all output is stored. The default value is
  "Aviary"

- stnsf:

  Path to file holding listening station information. Setting this
  changes the path from the default file path. See 'stns_p()' for more
  information

## Value

Full station name: the '*Station*' variable in the 'stations.csv'
database

## See also

- [`stn_station_p()`](https://kmoloney.github.io/brdstns/reference/stn_station_p.md)
  which produces the same output as *'stn_station_p()'* but uses a
  parameter list as an argument

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on the variables in the stations database file.

## Examples

``` r
mystns=system.file("extdata/stations.csv", package = "brdstns")
stn_station("Cedar","puc",stnsf=mystns)
#> [1] "Cedar_Cottage"
stn_station("XX","puc",stnsf=mystns)
#> Warning: A station with KEY of "XX" and a source of "puc" was not found in the stations database
#> [1] "Station not found in stations file '/home/runner/work/_temp/Library/brdstns/extdata/stations.csv'"
#> [1] Setting station name to "XX" using 'myparms$Stn_key' 
#> [1] "XX"
stn_station("Cedar","bw",stnsf=mystns)
#> Warning: A station with KEY of "Cedar" and a source of "bw" was not found in the stations database
#> [1] "Station not found in stations file '/home/runner/work/_temp/Library/brdstns/extdata/stations.csv'"
#> [1] Setting station name to "Cedar" using 'myparms$Stn_key' 
#> [1] "Cedar"
```
