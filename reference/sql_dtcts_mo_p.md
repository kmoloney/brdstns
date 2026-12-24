# Extract month of detection data from a Birdnet-PI SQLite database using parameter list

A file dialog is presented to open an SQLite database downloaded from a
Birdnet-PI station. A monthly subset of observation data for the
timeframe specified is extracted and returned via the parameter list.

## Usage

``` r
sql_dtcts_mo_p(myparms, mydbfile = "")
```

## Arguments

- myparms:

  List of parameter values to determine station, src and timeframe of
  data to download.

- mydbfile:

  File path of database to load. The default value of an empty
  `character` vector opens a file dialogue to load database. The
  database can also be loaded by providing a path to the file.

## Value

Parameter list including retrieved month of Birdnet-PI detections stored
as 'myparms\$brdfrm'

## See also

[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) for
parameter list structure

## Examples

``` r
##--------------------------
##-- Get a month of data
## -- Note: example database is not a full month
##--------------------------
dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
myparms=stns_p("Munn","pi",myyr=2024,mymo=2)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
myparms=sql_dtcts_mo_p(myparms,mydbfile=dbFile)
str(myparms, max.level = 1,digits.d=7)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : num 0
#>  $ myyr   : num 2024
#>  $ mymo   : num 2
#>  $ brdfrm :'data.frame': 565 obs. of  12 variables:
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "Aviary/brddat/stations.csv"
#>  $ ltype  : chr "stns"

##--------------------------
##-- Display two arbitrarily chosen detections
##--------------------------
myBirds=myparms$brdfrm
str(myBirds[c(25,42),], max.level = 1,digits.d=7, vec.len = 2)
#> 'data.frame':    2 obs. of  12 variables:
#>  $ Date      : chr  "2024-02-28" "2024-02-28"
#>  $ Time      : chr  "16:33:18" "16:14:33"
#>  $ Sci_Name  : chr  "Sitta carolinensis" "Dryobates villosus"
#>  $ Com_Name  : chr  "White-breasted Nuthatch" "Hairy Woodpecker"
#>  $ Confidence: num  0.7451388 0.893204
#>  $ Lat       : num  42.0253 42.0253
#>  $ Lon       : num  -93.6747 -93.6747
#>  $ Cutoff    : num  0.7 0.7
#>  $ Week      : int  8 8
#>  $ Sens      : num  1.25 1.25
#>  $ Overlap   : num  0 0
#>  $ File_Name : chr  "White-breasted_Nuthatch-75-2024-02-28-birdnet-16:33:18.mp3" "Hairy_Woodpecker-89-2024-02-28-birdnet-16:14:33.mp3"
```
