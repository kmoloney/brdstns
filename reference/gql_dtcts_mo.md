# Download one month of detection data from online GraphQL databases

Downloads data for bird listening stations from Birdweather.com
databases for BirdNET-Pi and PUC stations.

## Usage

``` r
gql_dtcts_mo(myparms)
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

## Value

Dataframe with retreived monthly data

## Details

- **Additional required parameters for** '*myparms*' (see
  [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md))**:**

  - **myyr** - An `numeric` that selects a year of data to processs.
    Must be a whole number between 1999 and 2026.

  - **mymo** - An `numeric` that selects a month of data to process.
    Must be a whole number between 1 and 12.

\* Note: For this function 'mysrc' connot be = "pi".

## See also

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)

## Examples

``` r
##------------------------------------
##-- Example setting up parameters to obtain data
##--    for a "bw" bird listening station.
##------------------------------------
mystns=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2026,mymo=11,mystnsf=mystns)
str(myparms)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "bw"
#>  $ myid   : int 3327
#>  $ myyr   : num 2026
#>  $ mymo   : num 11
#>  $ brdfrm : NULL
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "/home/runner/work/_temp/Library/brdstns/extdata/stations.csv"
#>  $ ltype  : chr "stns"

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
gql_dtcts_mo(myparms)->myDtctsOut
str(myDtctsOut$brdfrm[1,])
} # }
```
