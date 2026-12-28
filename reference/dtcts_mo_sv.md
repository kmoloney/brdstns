# Download and save a month of listening station data

Calls functions to query a PUC or BirdNET-Pi database for one month of
data. BirdNET-PI can be sourced either directly from an SQLite database
(`src` = *"pi"*) or from birdweather.com (`src` = *"bw"*). PUC data is
obtained from birdweather.com (`src` = "puc").  
  
When `src` = *"pi"*, `mydbfile` can be used to specify a name and path
of a BirdNET-PI SQLite database to load. The default value for
`mydbfile` of an empty string "" results in an 'open.file()' dialogue.
Once data are downloaded they are attached to the `myparms` list
variable `brdfrm`. Downloaded data are also saved as a dataframe as
".csv" and ".rsd" files, depending on the settings of the `svCSV` and
`svRDS` arguments.

- A CSV file is saved in an "archives-csv" subfolder.

- An RSD file is saved in an "archives" subfolder

## Usage

``` r
dtcts_mo_sv(myparms, mydbfile = "", svCSV = TRUE, svRDS = TRUE)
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

- svCSV:

  A `boolean`, when TRUE the function will save a ".csv" file of the
  downloaded data.

- svRDS:

  A `boolean`, when TRUE the function will save an ".rds" file of the
  downloaded data.

## Value

myparms with downloaded data attached

## Examples

``` r

##--------------------------
##-- Aviary parameter list and data directories before downloading and saving data
##--------------------------
fs::dir_tree()
#> .
#> └── Aviary
#>     └── brddat
#>         └── stations.csv
myparms=stns_p("Munn","pi",myyr=2025,mymo=6)
str(myparms, max.level = 1,digits.d=7, vec.len = 2)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : int 1
#>  $ myyr   : num 2025
#>  $ mymo   : num 6
#>  $ brdfrm : NULL
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "Aviary/brddat/stations.csv"
#>  $ ltype  : chr "stns"
##--------------------------
##-- Aviary parameter list after downloading data
##--------------------------
dtcts_mo_sv(myparms,mydbfile=myfile)->myparms
#> [1] "New data directory created: Aviary/Munn/Munn-pi/archives-csv"
#> [1] "Archive file saved to: Aviary/Munn/Munn-pi/archives-csv/2025-06-detections-Munn-pi.csv"
#> [1] "New data directory created: Aviary/Munn/Munn-pi/archives"
#> [1] "Archive file saved to: Aviary/Munn/Munn-pi/archives/2025-06-detections-Munn-pi.rds"
str(myparms, max.level = 1,digits.d=7, vec.len = 2)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : int 1
#>  $ myyr   : num 2025
#>  $ mymo   : num 6
#>  $ brdfrm :'data.frame': 134 obs. of  12 variables:
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "Aviary/brddat/stations.csv"
#>  $ ltype  : chr "stns"
##--------------------------
##-- Aviary data directories after saving example download
##--------------------------
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Munn
#>     │   └── Munn-pi
#>     │       ├── archives
#>     │       │   └── 2025-06-detections-Munn-pi.rds
#>     │       └── archives-csv
#>     │           └── 2025-06-detections-Munn-pi.csv
#>     └── brddat
#>         └── stations.csv
myBirds=myparms$brdfrm
##--------------------------
##-- Two arbitrarily chosen rows of the downloaded data (in column form)
##--------------------------
str(myBirds[c(25,39),], max.level = 1,digits.d=7, vec.len = 2)
#> 'data.frame':    2 obs. of  12 variables:
#>  $ Date      : chr  "2025-06-05" "2025-06-08"
#>  $ Time      : chr  "04:08:01" "04:58:30"
#>  $ Sci_Name  : chr  "Strix varia" "Cardinalis cardinalis"
#>  $ Com_Name  : chr  "Barred Owl" "Northern Cardinal"
#>  $ Confidence: num  0.761 0.5622
#>  $ Lat       : num  42.0253 42.0253
#>  $ Lon       : num  -93.6747 -93.6747
#>  $ Cutoff    : num  0.5 0.5
#>  $ Week      : int  23 23
#>  $ Sens      : num  1.25 1.25
#>  $ Overlap   : num  0 0
#>  $ File_Name : chr  "Barred_Owl-76-2025-06-05-birdnet-04:08:01.mp3" "Northern_Cardinal-56-2025-06-08-birdnet-04:58:30.mp3"

```
