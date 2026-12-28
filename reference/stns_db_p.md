# Get listening station database using a parameter list as an argument

Loads information for the bird listening stations that have been added
to the "stations.csv " database by the
[`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)
or
[`stns_add_p()`](https://kmoloney.github.io/brdstns/reference/stns_add_p.md)
functions.

## Usage

``` r
stns_db_p(myparms, stnsf = "", mssgs = FALSE)
```

## Arguments

- myparms:

  Parameter list. The key variable is *'myparms\$mystnsf'*

- stnsf:

  path to stations database file

- mssgs:

  a `boolean` variable determining if the database structure is printed
  to the console. The default value is FALSE.

## Value

Dataframe containing listening staton parameters

## Details

**The database contains the following information:**

- `Stn_key`: a `character` vector providing a short name for a specific
  physical bird listening station. Used as a KEY value for database
  searches.

- `Station`: a `character` vector providing the full name of the station
  (spaces are indicated by underscores). This value is used to name a
  subfolder under the stations root containing data for the station, in
  combination with the `Src` value, i.e., `*'stnsroot/Station-src'*`

- `Src`: a short `character` vector of the data source type being used.
  *Possible values are:*

  - `"puc"`: Data from a PUC device obtained by download using the
    GraphQL API functions in this package.

  - `"pi"`: Data from a BirdNET-PI station obtained from its on-board
    SQLite database file by using the SQLite functions in this package.

  - `"bw"`: Data from a BirdNET-PI station obtained by download using
    the GraphQL API code functions in this package.

- `id`: An `integer` that is a unique id number for a specific physical
  bird listening station.

  - *"puc"* station ids are set by the maintainers of Birdweather.com
    and obtained from the birdweather phone/tablet app,
    [map](https://app.birdweather.com) or
    [database](https://app.birdweather.com/data).

  - *"pi"* station ids are set by either
    [`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)
    or
    [`stns_add_p()`](https://kmoloney.github.io/brdstns/reference/stns_add_p.md)
    when adding a pi station to \*'stations.csv'", the stations database
    file.

  - *"bw"* station ids are set by the maintainers of Birdweather.com and
    obtained from the birdweather [map](https://app.birdweather.com) or
    [database](https://app.birdweather.com/data).

- `Lat`: a `number` providing the latitude for the station.

- `Lon`: a `number` providing the longitude for the station.

  - *Lat* and *Lon* coordinates for BirdNET-PI stations are initially
    obtained from settings in BirdNET-PI on the Raspberry-PI host
    device. Coordinates for PUC stations are reported by the onboard
    GPS. Coordinates in the "stations.csv" file can be changed to more
    appropriate values when need using
    [`stn_coord_set()`](https://kmoloney.github.io/brdstns/reference/stn_coord_set.md).

- `GeoF`: a `number` that defines a rectangular geofence around the
  (Lat,Lon) pair for a station.

- `Sublocs`: Boolean set to `TRUE` or `FALSE`. `FALSE` is the default.

  - Only relevant for stations that report from multiple locations
    (primarily PUCs). If Subloc is TRUE then there should be an entry in
    a "locations.csv" file for each separate location to be analyzed
    with appropriate geofencing. Locations functionality will be
    implemented in a package not yet released.

- `TZone`: a `character` vector giving the time zone of the station.
  This is set automatically from the Lat/Lon coordinates when the
  station is added to the stations database file.

  - Names for PUC stations are simple names set by the station owner. If
    the owner doesn't specify a name it is simply the station ID number.

  - Names for BirdNET-PI stations are given by station owner and a
    prefix of "BirdNET-Pi - " is added as a prefix by the Birdweather
    site for "bw" data.

- `dtFirst`: a `character` variable with the ISO 8610 date (YYYY-MM-DD)
  of the first reported observation.

- `dtLast`: a `character` variable with the ISO 8610 date (YYYY-MM-DD)
  of the last reported observation at the time station was added to the
  database.

*Database entries of a purely informational nature:*

- `state`: a `character` variable giving the state where the station is
  located.

- `country`: a `character` variable giving the country where the station
  is located.

- `continent`: a `character` variable giving the continent where the
  station is located (when available).

- `Bw_name`: a `character` vector with the name for the station in the
  Birdweather database.

## See also

- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  provides the same functionality as 'stns_db_p()'

- [`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)

- [`stns_add_p()`](https://kmoloney.github.io/brdstns/reference/stns_add_p.md)

## Examples

``` r
##--------------------------
##--- List stations database file structure
##--------------------------
mystns=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p("Munn","bw")
#> [1] "Station file Aviary/brddat/stations.csv was not found"
stns_db_p(myparms,stnsf=mystns,mssgs=TRUE)
#> 'data.frame':    4 obs. of  15 variables:
#>  $ Stn_key  : chr  "Munn" "Munn" "Cedar" "Trailridge"
#>  $ Station  : chr  "Munn" "Munn" "Cedar_Cottage" "Trail_Ridge"
#>  $ Src      : chr  "pi" "bw" "puc" "bw"
#>  $ id       : int  1 3327 3471 19977
#>  $ Lat      : num  42 42 40.7 42
#>  $ Lon      : num  -93.7 -93.7 -74.3 -93.7
#>  $ GeoF     : num  0.1 0.1 0.1 0.1
#>  $ Sublocs  : logi  FALSE FALSE FALSE FALSE
#>  $ TZone    : chr  "America/Chicago" "America/Chicago" "America/New_York" "America/Chicago"
#>  $ dtFirst  : chr  "2024-02-28" "2024-03-11" "2024-03-18" "2025-12-22"
#>  $ dtLast   : chr  "2026-12-02" "2026-12-10" "2026-12-10" "2026-12-23"
#>  $ State    : chr  "Iowa" "Iowa" "New Jersey" "Iowa"
#>  $ Country  : chr  "United States" "United States" "United States" "United States"
#>  $ Continent: chr  "North America" "North America" "North America" "North America"
#>  $ Bw_name  : chr  NA "BirdNET-Pi - Munn Woods" "Cedar Cottage" "BirdNET-Pi - Trail Ridge"
##--------------------------
##--- Get stations database and list key information
##--------------------------
Mystations=stns_db_p(myparms,stnsf=mystns)
head(Mystations[,1:11])
#>      Stn_key       Station Src    id      Lat       Lon GeoF Sublocs
#> 1       Munn          Munn  pi     1 42.02530 -93.67470  0.1   FALSE
#> 2       Munn          Munn  bw  3327 42.02524 -93.67468  0.1   FALSE
#> 3      Cedar Cedar_Cottage puc  3471 40.65740 -74.32165  0.1   FALSE
#> 4 Trailridge   Trail_Ridge  bw 19977 42.02544 -93.67442  0.1   FALSE
#>              TZone    dtFirst     dtLast
#> 1  America/Chicago 2024-02-28 2026-12-02
#> 2  America/Chicago 2024-03-11 2026-12-10
#> 3 America/New_York 2024-03-18 2026-12-10
#> 4  America/Chicago 2025-12-22 2026-12-23
##--------------------------
##--- List secondary information
##--------------------------
head(Mystations[,12:15])
#>        State       Country     Continent                  Bw_name
#> 1       Iowa United States North America                     <NA>
#> 2       Iowa United States North America  BirdNET-Pi - Munn Woods
#> 3 New Jersey United States North America            Cedar Cottage
#> 4       Iowa United States North America BirdNET-Pi - Trail Ridge
```
