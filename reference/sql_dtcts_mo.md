# Extract month of detection data from a Birdnet-PI SQLite database using individual arguments

Extract month of detection data from a Birdnet-PI SQLite database using
individual arguments

## Usage

``` r
sql_dtcts_mo(myyr, mymo, mydbfile = "")
```

## Arguments

- myyr:

  A `numeric` for the year of the data requested.

- mymo:

  A `numeric` for the month of the data requested.

- mydbfile:

  File path of database to load. The default value of an empty
  `character` vector opens a file dialogue to load database. The
  database can also be loaded by providing a path to the file.

## Value

A dataframe containing the month of detections requested.

## Examples

``` r
##--------------------------
##-- Get a month of data
##--------------------------
dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
myBirds=sql_dtcts_mo(2024,2,dbFile)
str(myBirds, max.level = 3,digits.d=7, vec.len = 2)
#> 'data.frame':    565 obs. of  12 variables:
#>  $ Date      : chr  "2024-02-28" "2024-02-28" ...
#>  $ Time      : chr  "19:55:05" "19:55:05" ...
#>  $ Sci_Name  : chr  "Anser caerulescens" "Anser caerulescens" ...
#>  $ Com_Name  : chr  "Snow Goose" "Snow Goose" ...
#>  $ Confidence: num  0.9578884 0.9734468 ...
#>  $ Lat       : num  42.0253 42.0253 42.0253 42.0253 42.0253 ...
#>  $ Lon       : num  -93.6747 -93.6747 -93.6747 -93.6747 -93.6747 ...
#>  $ Cutoff    : num  0.7 0.7 0.7 0.7 0.7 ...
#>  $ Week      : int  8 8 8 8 8 ...
#>  $ Sens      : num  1.25 1.25 1.25 1.25 1.25 ...
#>  $ Overlap   : num  0 0 0 0 0 ...
#>  $ File_Name : chr  "Snow_Goose-96-2024-02-28-birdnet-19:55:05.mp3" "Snow_Goose-97-2024-02-28-birdnet-19:55:05.mp3" ...
##--------------------------
##-- Display two arbitrarily chosen detections
##--------------------------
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
