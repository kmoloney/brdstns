# Constructs the name for a station's data files.

File names are based on the arguments to the function, which includes
`myyr`, `mymo`, and `mysrc` from the `myparms` list, as well as the
station's name obtained from the "stations.csv" database.

The constructed file name is of the form:
*"`myr`-`mymo`-`myinsert`-`station_name`-`mysrc`.`extn`"*.

## Usage

``` r
dtcts_fnm(myparms, mypath = "", myinsert = "detections", extn = ".csv")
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

- mypath:

  Relative path to file (optional)

- myinsert:

  A `character` vector containing a descriptive phrase for the data
  type. The string is inserted between date and station information in
  the file name. The default value is *"detections"*.

- extn:

  File extension for the file containing the data (default of ".csv")

## Value

Filename with the option of including the relative path to the file.

## Details

- **Additional required parameters for** '*myparms*' (see
  [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md))**:**

  - **myyr** - A `numeric` that selects a year of data to processs. Must
    be a whole number between 1999 and 2026.

  - **mymo** - A `numeric` that selects a month of data to process. Must
    be a whole number between 1 and 12.

## See also

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) -
  information on the structure of the `myparms` parameter list.

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md) -
  information on the stations database structure

## Examples

``` r
##--------------------------
##-- Filename
##--------------------------
myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
dtcts_fnm(myparms)
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] "2026-09-detections-Cedar-puc.csv"
##--------------------------
#---- No Month in parameter list
##--------------------------
myparms=stns_p("Cedar","puc",myyr=2026)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
dtcts_fnm(myparms)
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] "2026-detections-Cedar-puc.csv"
##--------------------------
#---- No Year in parameter list
##--------------------------
myparms=stns_p("Cedar","puc")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
dtcts_fnm(myparms)
#> [1] Station file 'Aviary/brddat/stations.csv' not found. 
#> [1] Setting station name to "Cedar" using the station key value 'myparms$mykey' 
#> [1] "0000-detections-Cedar-puc.csv"
##--------------------------
##-- Filename with stations.csv file in non-default location
##--------------------------
mystns=system.file("extdata/stations.csv", package = "brdstns")
myparms$mystnsf=mystns
dtcts_fnm(myparms,extn=".rds")
#> [1] "0000-detections-Cedar_Cottage-puc.rds"
dtcts_fnm(myparms,mypath="data/subfldr",extn=".rds")
#> [1] "data/subfldr/0000-detections-Cedar_Cottage-puc.rds"
```
