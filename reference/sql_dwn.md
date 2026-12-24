# Get detection data from BirdNET-PI SQLite database

Loads detection database for a BirdNET-PI station

## Usage

``` r
sql_dwn(mydbfile = "")
```

## Arguments

- mydbfile:

  File name and path of a BirdNET-PI SQLite database. The default value
  of an empty string `""` results in an '`open.file()`' dialogue.

## Value

Bird detection data from an SQLite database

## Examples

``` r
dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
myDtcts=sql_dwn(dbFile)
str(myDtcts)
#> 'data.frame':    565 obs. of  12 variables:
#>  $ Date      : chr  "2024-02-29" "2024-02-29" "2024-02-29" "2024-02-29" ...
#>  $ Time      : chr  "17:36:30" "16:59:30" "16:59:15" "16:59:15" ...
#>  $ Sci_Name  : chr  "Poecile atricapillus" "Poecile atricapillus" "Poecile atricapillus" "Poecile atricapillus" ...
#>  $ Com_Name  : chr  "Black-capped Chickadee" "Black-capped Chickadee" "Black-capped Chickadee" "Black-capped Chickadee" ...
#>  $ Confidence: num  0.703 0.859 0.851 0.754 0.786 ...
#>  $ Lat       : num  42 42 42 42 42 ...
#>  $ Lon       : num  -93.7 -93.7 -93.7 -93.7 -93.7 ...
#>  $ Cutoff    : num  0.7 0.7 0.7 0.7 0.7 0.7 0.7 0.7 0.7 0.7 ...
#>  $ Week      : int  8 8 8 8 8 8 8 8 8 8 ...
#>  $ Sens      : num  1.25 1.25 1.25 1.25 1.25 1.25 1.25 1.25 1.25 1.25 ...
#>  $ Overlap   : num  0 0 0 0 0 0 0 0 0 0 ...
#>  $ File_Name : chr  "Black-capped_Chickadee-70-2024-02-29-birdnet-17:36:30.mp3" "Black-capped_Chickadee-86-2024-02-29-birdnet-16:59:30.mp3" "Black-capped_Chickadee-85-2024-02-29-birdnet-16:59:15.mp3" "Black-capped_Chickadee-75-2024-02-29-birdnet-16:59:15.mp3" ...
```
