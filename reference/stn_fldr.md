# Folder path for storing a bird listening station's data.

Creates a relative path for a folder to contain downloaded bird
listening station data and subsequent data transformations, and output
of analyses. The path is built off of the station name and data source.
The default root of the path is 'Aviary', the `<dataroot>`, under the
current working directory. The default folder location can be changed
through the parameter list built using
[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md).Subfolders
can be added to the main folder path.

## Usage

``` r
stn_fldr(myparms, sbfldr = "", setDir = FALSE)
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

- sbfldr:

  A \`character vector for producing a subfolder or nested subfolders
  under the main station directory. This is usually
  '/stnm/stnm-src/sbfldr'

- setDir:

  A `boolean` with default of `FALSE`. When `TRUE`, directories in the
  path will be created recursively, if they don't already exist.

## Value

Folder path for a station's data in the form
`"<dataroot>/station/station-src/"`

## See also

- [`dtcts_fnm()`](https://kmoloney.github.io/brdstns/reference/dtcts_fnm.md) -
  related function that provides a filename for a downloaded datafile.

- [`dtcts_fldr_fnm()`](https://kmoloney.github.io/brdstns/reference/dtcts_fldr_fnm.md) -
  a convenience function that sets a file name and path by linking
  together `stn_fldr()` and
  [`dtcts_fnm()`](https://kmoloney.github.io/brdstns/reference/dtcts_fnm.md).

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) -
  for information on the function used to produce the parameter list
  argument.

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md) -
  for information on the stations.csv database which provides the
  station name for path building.

## Examples

``` r
#> Error: [ENOENT] Failed to copy '/brddat/stations.csv' to 'Aviary/brddat/stations.csv': no such file or directory
##--------------------------
##-- Initial directory structure
##--------------------------
fs::dir_tree()
#> .
#> └── Aviary
#>     └── brddat
##--------------------------
##--Folder for station registered
##-- in stations database at
##-- standard location.
##--  Create directory.
##--------------------------
myparm=stns_p("Cedar","puc")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
stn_fldr(myparm,setDir=TRUE)->thepath
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] "New data directory created: Aviary/Cedar/Cedar-puc"
cat('The path: "',thepath,'"',sep="")
#> The path: "Aviary/Cedar/Cedar-puc"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Cedar
#>     │   └── Cedar-puc
#>     └── brddat
##--------------------------
##-- Get path for new station, but
##-- don't create the directory
##--------------------------
myparm=stns_p("Trailridge","bw")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
stn_fldr(myparm,sbfldr="archive")->thepath
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Trailridge" using the station key value 'myparms$mykey' 
cat('The path: "',thepath,'"',sep="")
#> The path: "Aviary/Trailridge/Trailridge-bw/archive"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Cedar
#>     │   └── Cedar-puc
#>     └── brddat
##--------------------------
##-- Create the directory
##--------------------------
stn_fldr(myparm,setDir=TRUE)->thepath
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Trailridge" using the station key value 'myparms$mykey' 
#> [1] "New data directory created: Aviary/Trailridge/Trailridge-bw"
cat('The path: "',thepath,'"',sep="")
#> The path: "Aviary/Trailridge/Trailridge-bw"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Cedar
#>     │   └── Cedar-puc
#>     ├── Trailridge
#>     │   └── Trailridge-bw
#>     └── brddat
##--------------------------
##-- New station with subfolder
##-- with directory structure saved
##--------------------------
myparm=stns_p("Munn","bw")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
stn_fldr(myparm,sbfldr="detections",setDir=TRUE)->thepath
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Munn" using the station key value 'myparms$mykey' 
#> [1] "New data directory created: Aviary/Munn/Munn-bw/detections"
cat('The path: "',thepath,'"',sep="")
#> The path: "Aviary/Munn/Munn-bw/detections"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Cedar
#>     │   └── Cedar-puc
#>     ├── Munn
#>     │   └── Munn-bw
#>     │       └── detections
#>     ├── Trailridge
#>     │   └── Trailridge-bw
#>     └── brddat
##--------------------------
##-- Stations database
##-- in non-default location.
##-- No directory created.
##--------------------------
mystns=system.file("extdata/stations.csv", package = "brdstns")
myparm=stns_p("Munn","pi",mystnsf=mystns)
stn_fldr(myparm)->thepath
cat('The path: "',thepath,'"',sep="")
#> The path: "Aviary/Munn/Munn-pi"
fs::dir_tree()
#> .
#> └── Aviary
#>     ├── Cedar
#>     │   └── Cedar-puc
#>     ├── Munn
#>     │   └── Munn-bw
#>     │       └── detections
#>     ├── Trailridge
#>     │   └── Trailridge-bw
#>     └── brddat
##--------------------------
##-- Unregistered station.
##-- No directory created.
##--------------------------
myparm=stns_p("Unknown","puc")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
stn_fldr(myparm)->thepath
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Unknown" using the station key value 'myparms$mykey' 
cat('The path: "',thepath,'"',sep="")
#> The path: "Aviary/Unknown/Unknown-puc"


```
