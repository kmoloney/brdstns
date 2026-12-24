# Filename with relative path

Creates a path/filename string for loading and saving downloaded bird
listening station data. The default location is the working directory.

## Usage

``` r
dtcts_fldr_fnm(myparms, sbfldr = "", extn = ".csv", setDir = FALSE)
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

- extn:

  File extension for the file containing the data (default of ".csv")

- setDir:

  A `boolean` with default of `FALSE`. When `TRUE`, directories in the
  path will be created recursively, if they don't already exist.

## Value

File name with its relative path

## Details

- **Additional required parameters for** '*myparms*' (see
  [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md))**:**

  - **myyr** - A `numeric` that selects a year of data to processs. Must
    be a whole number between 1999 and 2026.

  - **mymo** - A `numeric` that selects a month of data to process. Must
    be a whole number between 1 and 12.

## See also

- [`stn_fldr()`](https://kmoloney.github.io/brdstns/reference/stn_fldr.md) -
  function called by this function that sets the relative path to the
  file.

- [`dtcts_fnm()`](https://kmoloney.github.io/brdstns/reference/dtcts_fnm.md) -
  function called by this function that sets the file name for detection
  data.

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) -
  information on the structure of the `myparms` parameter list.

## Examples

``` r

#> Error: `path` must be a directory
##--------------------------
##-- Construct filename and path
##--------------------------
myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
dtcts_fldr_fnm(myparms,sbfldr="archives")
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] "Aviary/Cedar/Cedar-puc/archives/2026-09-detections-Cedar-puc.csv"

##--------------------------
##-- Construct file name and path
##--   Stations database file
##--   "stations.csv"
##--   in non-default location.
##--------------------------
mystns=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
myparms$mystnsf=mystns
dtcts_fldr_fnm(myparms,sbfldr="archives",extn=".rds")
#> [1] "Aviary/Cedar_Cottage/Cedar_Cottage-puc/archives/2026-09-detections-Cedar_Cottage-puc.rds"

```
