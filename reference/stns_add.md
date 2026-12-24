# Add station to stations' database using individual arguments

A station is added to stations' database using inidividual arguments.
(see
[`stns_add_p()`](https://kmoloney.github.io/brdstns/reference/stns_add_p.md))for
the equivalent function using a parameter list). Parameters must include
the KEY values 'myparms\$stnkey' and 'myparms\$src'.

## Usage

``` r
stns_add(
  mykey,
  mysrc,
  myid = 0,
  mystation = "",
  mystnsf = "",
  root = "",
  myquery = TRUE
)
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
  listening station.

  - For **"puc"** and **"bw"**: When adding a new station a value for
    this parameter must be entered that is associated with the ID number
    given to the station by the administrators at Birdweather.com. The
    number can be found either in the Birdweather.app on a phone or
    tablet or online at [Birdweather.com](https://app.birdweather.com).

  - For **"pi"**: This should be set to 0 for a new station, the
    default; 'stns_add_p()' will provide the next available integer for
    pi stations starting with '1' for the first "pi" station added.

- mystation:

  A `character` vector providing a full name for the station if it
  differs from '`myparms$mykey`'. The default is to set the full station
  name to '`myparms$mykey`'.

- mystnsf:

  A `character` vector of the path to the stations' database. The
  default is "Aviary/brddat/stations.csv". See
  [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for more information.

- root:

  Root directory for saving data, default is 'Aviary' and should be kept
  in most cases.

- myquery:

  A `boolean` with a default of '`TRUE`'. When the value is '`TRUE`' the
  function will prompt for permission to create a new '*stations.csv*'
  file if one doesn't currently exist. A value of '`FALSE`' should only
  be used when creating examples in the source code.

## Value

One row dataframe containing station information.

## See also

- [`stns_add_p()`](https://kmoloney.github.io/brdstns/reference/stns_add_p.md)
  is equivalent to 'stns_add()' but uses a parameter list as an argument
  instead of individual parameters.

## Examples

``` r
##---------------------
##---- Add new station when no stations database file exists yet
##---------------------
stns_add(mykey="Trailridge",mysrc="bw",myid=19977,
          mystnsf="Aviary/brddat/stations.csv",myquery=FALSE)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] "New data directory created: Aviary/Trail_Ridge/Trail_Ridge-bw"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Trail_Ridge
#>     │   └── Trail_Ridge-bw
#>     └── brddat
#>         └── stations.csv
##---------------------
##---- Add a second station when stations database file already exists
##---------------------
stns_add(mykey="Munn",mysrc="bw",myid=3327,mystnsf="Aviary/brddat/stations.csv",myquery=FALSE)
#> [1] "New data directory created: Aviary/Munn_Woods/Munn_Woods-bw"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Munn_Woods
#>     │   └── Munn_Woods-bw
#>     ├── Trail_Ridge
#>     │   └── Trail_Ridge-bw
#>     └── brddat
#>         └── stations.csv
##---------------------
##---- Show the contents of the resulting stations.csv file
##---------------------
df <- read.csv("Aviary/brddat/stations.csv")
print("Primary data:")
#> [1] "Primary data:"
print(head(df[,1:11]), row.names = FALSE, right = FALSE)
#>  Stn_key    Station     Src id    Lat      Lon       GeoF Sublocs
#>  Trailridge Trail_Ridge bw  19977 42.02544 -93.67442 0.1  FALSE  
#>  Munn       Munn_Woods  bw   3327 42.02524 -93.67468 0.1  FALSE  
#>  TZone           dtFirst    dtLast    
#>  America/Chicago 2025-12-22 2026-12-24
#>  America/Chicago 2024-03-11 2026-12-24
print("Secondary data:")
#> [1] "Secondary data:"
print(head(df[,12:15]), row.names = FALSE, right = FALSE)
#>  State Country       Continent     Bw_name                 
#>  Iowa  United States North America BirdNET-Pi - Trail Ridge
#>  Iowa  United States North America BirdNET-Pi - Munn Woods 
```
