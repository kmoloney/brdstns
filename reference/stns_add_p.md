# Add station to stations' database using a parameter list as an argument

A station is added to stations' database using a parameter list as the
main argument (see
[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) for
more information). Parameters must include the KEY values
'myparms\$stnkey' and 'myparms\$src'.

## Usage

``` r
stns_add_p(myparms, mystation = "", myquery = TRUE)
```

## Arguments

- myparms:

  A `list` containing parameters for functions accessing data for
  physical bird listening stations. See help for
  '[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)'
  for information on the contents of the parameter list. Two key value
  parameters that are always required are listed below. For some
  functions additional parameters are required and will be listed in the
  details section.

  - **`mykey`**: A `character` vector providing a short name for a
    specific physical bird listening station. Used as a KEY value for
    the '*stations.csv*' database file in conjunction with the '*mysrc*'
    value.

  - **`mysrc`**: A short `character` vector of the data source type for
    a station. Used as a KEY value for the '*stations.csv*' database
    file in conjunction with the '*mykey*' value. *Possible values are:*

    - *"pi"*: A BirdNET-PI station with a data source obtained directly
      from the on-board SQLite database file. This will require read
      access to the SQLite database file.

    - *"bw"*: A BirdNET-PI station with a data source downloaded using
      the GraphQL API code functions in this package.

    - *"puc"*: A PUC station with a data source downloaded using the
      GraphQL API functions in this package.

- mystation:

  A `character` vector providing a full name for the station if it
  differs from '`myparms$mykey`'. The default is to set the full station
  name to '`myparms$mykey`'.

- myquery:

  A `boolean` with a default of '`TRUE`'. When the value is '`TRUE`' the
  function will prompt for permission to create a new '*stations.csv*'
  file if one doesn't currently exist. A value of '`FALSE`' should only
  be used when creating examples in the source code.

## Value

The newly updated '*stations.csv*' file.

## Details

**Additional required parameters for '`myparms`'**

- **`myid`**: An `integer` that is a unique id number for a specific
  physical bird listening station.

  - For **"puc"** and **"bw"**: When adding a new station a value for
    this parameter must be entered that is associated with the ID number
    given to the station by the administrators at Birdweather.com. The
    number can be found either in the Birdweather.app on a phone or
    tablet or online at [Birdweather.com](https://app.birdweather.com).

  - For **"pi"**: This should be set to 0 for a new station, the
    default; 'stns_add_p()' will provide the next available integer for
    pi stations starting with '1' for the first "pi" station added.

**Optional parameters for '`myparms`'**

- `myroot`: `character` vector providing the root location for data
  storage. The default is `Aviary`.

- `mystnsf`: The default value is *`"<myroot>/brddat/stations.csv"`*.
  This can be changed if a different location for storing the
  'stations.csv' file is being used.

## See also

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
  function for setting a parameter list

- [`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)
  provides the same functionality as this function but uses individual
  arguments instead of a parameter list.

## Examples

``` r

##---------------------
##---- Add new station when no stations database file exists yet
##---------------------
myparms<-stns_p(mykey="Trailridge",mysrc="bw",myid=19977)
stns_add_p(myparms,mystation="Munn" ,myquery=FALSE)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> [1] "New data directory created: Aviary/Munn/Munn-bw"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Munn
#>     │   └── Munn-bw
#>     └── brddat
#>         └── stations.csv
##---------------------
##---- Add a second station when stations database file already exists
##---------------------
myparms<-stns_p(mykey="Munn",mysrc="bw",myid=6886)
stns_add_p(myparms,mystation="Munn",myquery=FALSE)
#> [1] "New data directory created: Aviary/Munn/Munn-puc"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Munn
#>     │   ├── Munn-bw
#>     │   └── Munn-puc
#>     └── brddat
#>         └── stations.csv
##---------------------
##---- Show the contents of the resulting stations.csv file
##---------------------
df <- read.csv("Aviary/brddat/stations.csv")
print("Primary data:")
#> [1] "Primary data:"
print(head(df[,1:11]), row.names = FALSE, right = FALSE)
#>  Stn_key    Station Src id    Lat      Lon       GeoF Sublocs TZone          
#>  Trailridge Munn    bw  19977 42.02544 -93.67442 0.1  FALSE   America/Chicago
#>  Munn       Munn    puc  6886 42.02517 -93.67448 0.1  FALSE   America/Chicago
#>  dtFirst    dtLast    
#>  2025-12-22 2026-12-30
#>  2024-08-20 2026-12-30
print("Secondary data:")
#> [1] "Secondary data:"
print(head(df[,12:15]), row.names = FALSE, right = FALSE)
#>  State Country       Continent     Bw_name                 
#>  Iowa  United States North America BirdNET-Pi - Trail Ridge
#>  Iowa  United States North America Brdbrain                

```
