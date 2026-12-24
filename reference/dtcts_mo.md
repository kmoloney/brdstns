# Download a month of listening station data

Calls functions to query a PUC or BirdNET-Pi database for one month of
data. BirdNET-PI can be sourced either directly from an SQLite database
(`src` = *"pi"*) or from birdweather.com (`src` = *"bw"*). PUC data is
obtained from birdweather.com (`src` = "puc").  
  
When `src` = *"pi"*, `mydbfile` can be used to specify a name and path
of a BirdNET-PI SQLite database to load. The default value for
`mydbfile` of an empty string "" results in an 'open.file()' dialogue.

## Usage

``` r
dtcts_mo(myparms, mydbfile = "")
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

- mydbfile:

  File name and path of a BirdNET-PI SQLite database. The default value
  of an empty string `""` results in an '`open.file()`' dialogue.

## Value

Parameter list with downloaded data attached to '*`myparms$brdfrm`*'

## Details

- **Additional required parameters for** '*myparms*' (see
  [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md))**:**

  - **myyr** - A `numeric` that selects a year of data to processs. Must
    be a whole number between 1999 and 2026.

  - **mymo** - A `numeric` that selects a month of data to process. Must
    be a whole number between 1 and 12.

## See also

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) -
  A `function` creating a parameter list structure that is used as the
  argument for *'myparms'*.

- [`sql_dtcts_mo_p()`](https://kmoloney.github.io/brdstns/reference/sql_dtcts_mo_p.md) -
  A `function` for downloading a month of data from native BirdNET-Pi
  databases; called by this function when `myparms$mysrc`="pi".

- [`gql_dtcts_mo()`](https://kmoloney.github.io/brdstns/reference/gql_dtcts_mo.md) -
  A `function` for downloading a month of data from
  [Birdweather.com](https://birdweather.com) databases; called by this
  function when `myparms$mysrc`="bw" or "puc".

## Examples

``` r
##------------------------------------
##-- Example retrieving data from an internal SQLite database
##--    for a "pi" bird listening station.
##------------------------------------
stnf=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p(mykey = "Munn", mysrc ="pi",myyr=2025,mymo=12,mystnsf=stnf)
mydbf=system.file("extdata/Munn_2025_sub.db", package = "brdstns")
dtcts_mo(myparms,mydbfile=mydbf)->myDtctsOut
str(myDtctsOut, max.level = 1,digits.d=7, vec.len = 2)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : int 1
#>  $ myyr   : num 2025
#>  $ mymo   : num 12
#>  $ brdfrm :'data.frame': 155 obs. of  12 variables:
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "/home/runner/work/_temp/Library/brdstns/extdata/stations.csv"
#>  $ ltype  : chr "stns"
str(myDtctsOut$brdfrm[c(38,56),],digits.d=7, vec.len = 2)
#> 'data.frame':    2 obs. of  12 variables:
#>  $ Date      : chr  "2025-12-08" "2025-12-12"
#>  $ Time      : chr  "07:08:30" "00:35:58"
#>  $ Sci_Name  : chr  "Cardinalis cardinalis" "Branta canadensis"
#>  $ Com_Name  : chr  "Northern Cardinal" "Canada Goose"
#>  $ Confidence: num  0.5242 0.5058
#>  $ Lat       : num  42.0253 42.0253
#>  $ Lon       : num  -93.6747 -93.6747
#>  $ Cutoff    : num  0.5 0.5
#>  $ Week      : int  50 50
#>  $ Sens      : num  1.25 1.25
#>  $ Overlap   : num  0 0
#>  $ File_Name : chr  "Northern_Cardinal-52-2025-12-08-birdnet-07:08:30.mp3" "Canada_Goose-51-2025-12-12-birdnet-00:35:58.mp3"
if (FALSE) { # \dontrun{
##------------------------------------
##-- Example Not Run
##------------------------------------
##-- The example code below can be copy/pasted into the console and run.
##-- It will download data from birdweather.com using the
##-- GrapQL API.  This takes some time as it is a full month of data.
##------------------------------------
stnf=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2025,mymo=12,mystnsf=stnf)
dtcts_mo(myparms)->myDtctsOut
str(myDtctsOut$brdfrm[1,])} # }
```
