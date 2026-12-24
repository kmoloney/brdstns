# Create a list of arguments for database management and downloads

Constructs a list of parameters to pass to brdstns routines for managing
the stations' database file and downloading data.

## Usage

``` r
stns_p(
  mykey,
  mysrc,
  myid = 0,
  myyr = 0,
  mymo = 0,
  brdfrm = NULL,
  myroot = "",
  mystnsf = "",
  mssgs = FALSE
)
```

## Arguments

- mykey:

  A `character` vector providing a short name for a specific physical
  bird listening station. Used as a KEY value for database searches.

- mysrc:

  A short `character` vector of the data source type being used.
  *Possible values are:*

  - `"pi"`: Data from a BirdNET-PI station obtained from its on-board
    SQLite database file by using the SQLite functions in this package.

  - `"puc"`: Data from a PUC device obtained by download using the
    GraphQL API functions in this package.

  - `"bw"`: Data from a BirdNET-PI station obtained by download using
    the GraphQL API code functions in this package.

- myid:

  An `integer` that is a unique id number for a specific physical bird
  listening station.

- myyr:

  An `integer` that selects a year of data to processs. The default is
  `0` which selects all years. Several functions in the package require
  a specific year to be entered.

- mymo:

  An `integer` that selects a month of data to process. The default is
  `0` which selects all months. Several functions in the package require
  a specific month to be entered

- brdfrm:

  Parameter holding a data frame to pass on to subsequent function
  calls. The default is `NULL`. Generally to be set internally by
  package functions.

- myroot:

  A `character` vector providing the root location for data storage. The
  default is `Aviary`.

- mystnsf:

  A `character` vector of the path to the stations' database. The
  default is "Aviary/brddat/stations.csv". See
  [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for more information.

- mssgs:

  A `boolean` variable determining if function messages are printed to
  the console. The default value is FALSE.

## Value

List containing parameters for brdstns routines

## Details

### Parameters in list not set directly through function arguments

- *ltype:* A `character` vector indicating the type of parameter list,
  in this case one used by the brdstns package and set to a value of
  *"stns"*. It is used purely for informational value.

## See also

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  for information on the parameter list arguments in relationship to the
  structure of the stations' database file *'stations.csv'*

## Examples

``` r
mystns=system.file("extdata/stations.csv", package = "brdstns")
#-----------
#-- Don't print messages
#-----------
myparms<-stns_p("Munn","pi",mystnsf=mystns)
#-----------
#-- Print messages
#-----------
myparms<-stns_p("Munn","pi",mystnsf=mystns,mssgs=TRUE)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : int 1
#>  $ myyr   : num 0
#>  $ mymo   : num 0
#>  $ brdfrm : NULL
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "/home/runner/work/_temp/Library/brdstns/extdata/stations.csv"
#>  $ ltype  : chr "stns"
#-----------
#-- Change various parameters from their defaults
#-----------
myparms<-stns_p("Munn","pi",myyr=2026,mymo="9",mystnsf=mystns,mssgs=TRUE)
#> 
#> An acceptable numeric value for 'plist$mymo' is required to be in the parameter list passed to the function.
myparms<-stns_p("Munn","pi",myyr=2026,mymo=9,mystnsf=mystns,mssgs=TRUE)
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : int 1
#>  $ myyr   : num 2026
#>  $ mymo   : num 9
#>  $ brdfrm : NULL
#>  $ myroot : chr "Aviary"
#>  $ mystnsf: chr "/home/runner/work/_temp/Library/brdstns/extdata/stations.csv"
#>  $ ltype  : chr "stns"
myparms<-stns_p("Munn","pi",myyr=2026,mymo=9,myroot="data",mssgs=TRUE)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "pi"
#>  $ myid   : num 0
#>  $ myyr   : num 2026
#>  $ mymo   : num 9
#>  $ brdfrm : NULL
#>  $ myroot : chr "data"
#>  $ mystnsf: chr "data/brddat/stations.csv"
#>  $ ltype  : chr "stns"
myparms<-stns_p("Munn","bw",myyr=2026,mymo=9,myroot="data",mssgs=TRUE)
#> [1] "Station file Aviary/brddat/stations.csv was not found"
#> List of 9
#>  $ mykey  : chr "Munn"
#>  $ mysrc  : chr "bw"
#>  $ myid   : num 0
#>  $ myyr   : num 2026
#>  $ mymo   : num 9
#>  $ brdfrm : NULL
#>  $ myroot : chr "data"
#>  $ mystnsf: chr "data/brddat/stations.csv"
#>  $ ltype  : chr "stns"
```
