# Stations Database

The stations database file is used to register bird listening stations
whose data will be made available for download and analysis. By default
the information is stored in the comma delimited file
“Aviary/brddat/stations.csv” under the working directory. This file can
be modified by a suitable editor or by the functions provided in this
package. The default file location can also be changed if desired, using
the `'stnsf'` argument for individual functions or through the parameter
list created by the function ‘stns_p()’. (See the “Parameter list”
article for more information.)

### Stations database example

------------------------------------------------------------------------

| Stn_key | Station | Src | id | Lat | Lon | GeoF | Sublocs | TZone | dtFirst | dtLast | State | Country | Continent | Bw_name |
|:---|:---|:---|---:|---:|---:|---:|:---|:---|:---|:---|:---|:---|:---|:---|
| Munn | Munn | pi | 1 | 42.02530 | -93.67470 | 0.1 | FALSE | America/Chicago | 2024-02-28 | 2026-12-02 | Iowa | United States | North America | NA |
| Munn | Munn | bw | 3327 | 42.02524 | -93.67468 | 0.1 | FALSE | America/Chicago | 2024-03-11 | 2026-12-10 | Iowa | United States | North America | BirdNET-Pi - Munn Woods |
| Cedar | Cedar_Cottage | puc | 3471 | 40.65740 | -74.32165 | 0.1 | FALSE | America/New_York | 2024-03-18 | 2026-12-10 | New Jersey | United States | North America | Cedar Cottage |
| Trailridge | Trail_Ridge | bw | 19977 | 42.02544 | -93.67442 | 0.1 | FALSE | America/Chicago | 2025-12-22 | 2026-12-23 | Iowa | United States | North America | BirdNET-Pi - Trail Ridge |

------------------------------------------------------------------------

### The database contains the following information:

- **Stn_key**: a `character` vector providing a short name for a
  specific physical bird listening station, which is used as a KEY value
  for database searches.

- **Station**: a `character` vector providing the full name of the
  station (spaces are indicated by underscores). This value is used to
  name a subfolder under the stations root containing data for the
  station, in combination with the `Src` value, i.e.,
  `'stnsroot/Station-src'`.

- **Src**: a short `character` vector of the data source type being
  used. There are three available sources of data for adding stations to
  the database file:

  - *“puc”*: Data from a PUC device obtained by download using the
    GraphQL API functions in this package.

  - *“pi”*:Data from a BirdNET-PI station obtained from its on-board
    SQLite database file by using the SQLite functions in this package.

  - *“bw”*:Data from a BirdNET-PI station obtained by download using the
    GraphQL API code functions in this package.

**Note**:  
\* *“puc”* and *“bw” station ids are set by the maintainers of
Birdweather.com and obtained from the birdweather phone/tablet app,
[map](https://app.birdweather.com) or
[database](https://app.birdweather.com/data).  
\** ”pi”\* station ids are set automatically by either \[stns_add()\] or
\[stns_add_p()\] when adding a pi station to \*‘stations.csv’“, the
stations database file.

- **id**: An `integer` that is a unique id number for a specific
  physical bird listening station.

- **Lat**: a `number` providing the latitude for the station.

- **Lon**: a `number` providing the longitude for the station.

**Note**: `Lat` and `Lon` coordinates for BirdNET-PI stations are
initially obtained from settings in BirdNET-PI on the Raspberry-PI host
device. Coordinates for PUC stations are reported by the onboard GPS.
Coordinates in the “stations.csv” file can be changed to more
appropriate values when needed using
[`stn_coord_set()`](https://kmoloney.github.io/brdstns/reference/stn_coord_set.md).

- **GeoF**: a `number` that defines a rectangular geofence around the
  (Lat,Lon) pair for a station. Any (Lat+-`Geof`,Lon+-`Geof`) is
  considered to be located at the (Lat,Lon) associated with the station.

- **Sublocs**: Boolean set to `TRUE` or `FALSE`. `FALSE` is the default.

**Note**: Only relevant for stations that report from multiple locations
(primarily PUCs). If Subloc is TRUE then there should be an entry in a
“locations.csv” file for each separate location to be analyzed with
appropriate geofencing. Locations functionality will be implemented in a
package not yet released.

- **TZone**: a `character` vector giving the time zone of the station.
  This is set automatically from the Lat/Lon coordinates when the
  station is added to the stations database file.

- **dtFirst**: a `character` variable with the ISO 8610 date
  (YYYY-MM-DD) of the first reported observation.

- **dtLast**: a `character` variable with the ISO 8610 date (YYYY-MM-DD)
  of the last reported observation at the time station was added to the
  database. It may be given a `NA` value if it is a “pi” station.

- **State**: a `character` variable giving the state where the station
  is located.

- **Country**: a `character` variable giving the country where the
  station is located.

- **Continent**: a `character` variable giving the continent where the
  station is located (when available).

- **Bw_name**: a `character` vector with the name for the station in the
  Birdweather database.

**Note**: `Bw_name`’s for PUC stations are simple names set by the
station owner. If the owner doesn’t specify a name it is simply the
station ID number. `Bw_name`s for BirdNET-PI stations are given by
station owner and a prefix of “BirdNET-Pi -” is added as \>a prefix by
the Birdweather site for “bw” data.

### **Creating a stations database from scratch**

- ### Step 1: set up a parameter list

  \> myparms\<-stns_p(mykey=“Cedar”,mysrc=“puc”,myid=3471)  
  \> str(myparms)

&nbsp;

    #> List of 9
    #>  $ mykey  : chr "Cedar"
    #>  $ mysrc  : chr "puc"
    #>  $ myid   : num 3471
    #>  $ myyr   : num 0
    #>  $ mymo   : num 0
    #>  $ brdfrm : NULL
    #>  $ myroot : chr "Aviary"
    #>  $ mystnsf: chr "Aviary/brddat/stations.csv"
    #>  $ ltype  : chr "stns"

- ### Step 2: add the first station

  - **A) Add the station**

\> stns_add_p(myparms)  
\> fs::dir_tree(“Aviary”)

    #> [1] "Station file Aviary/brddat/stations.csv was not found"
    #> [1] "Station file Aviary/brddat/stations.csv was not found"
    #> [1] "New data directory created: Aviary/Cedar_Cottage/Cedar_Cottage-puc"
    #> Aviary
    #> ├── Cedar_Cottage
    #> │   └── Cedar_Cottage-puc
    #> └── brddat
    #>     └── stations.csv

**Note**: In an interactive session you will prompted by the console to
give permission to add a new directory.

- **B) Inspect the output**

\> mystns\<-stns_db()  
\> knitr::kable(mystns)

------------------------------------------------------------------------

| Stn_key | Station | Src | id | Lat | Lon | GeoF | Sublocs | TZone | dtFirst | dtLast | State | Country | Continent | Bw_name |
|:---|:---|:---|---:|---:|---:|---:|:---|:---|:---|:---|:---|:---|:---|:---|
| Cedar | Cedar_Cottage | puc | 3471 | 40.6566 | -74.328 | 0.1 | FALSE | America/New_York | 2024-03-18 | 2027-01-02 | New Jersey | United States | North America | Cedar Cottage |

- ### Step 3: add additional stations

  - **A) Add the stations**  

\> myparms\<-stns_p(mykey=“Munn”,mysrc=“bw”,myid=3327)  
\> stns_add_p(myparms)\<br \>
myparms\<-stns_p(mykey=“Munn”,mysrc=“pi”)  
\> stns_add_p(myparms,mystation=“Munn_Woods”)  

**Note**: When adding a “pi” station in an interactive session you will
prompted by the console to open a SQLite database associated with the
BirdNET-PI station.

    #> [1] "New data directory created: Aviary/Munn_Woods/Munn_Woods-bw"
    #> Warning: A station with KEY of "Munn" and a source of "pi" was not found in the stations database
    #> Aviary
    #> ├── Cedar_Cottage
    #> │   └── Cedar_Cottage-puc
    #> ├── Munn_Woods
    #> │   ├── Munn_Woods-bw
    #> │   └── Munn_Woods-pi
    #> └── brddat
    #>     └── stations.csv

- **B) Inspect the output**  

\> mystns\<-stns_db()  
\> knitr::kable(mystns)

------------------------------------------------------------------------

| Stn_key | Station | Src | id | Lat | Lon | GeoF | Sublocs | TZone | dtFirst | dtLast | State | Country | Continent | Bw_name |
|:---|:---|:---|---:|---:|---:|---:|:---|:---|:---|:---|:---|:---|:---|:---|
| Cedar | Cedar_Cottage | puc | 3471 | 40.65660 | -74.32800 | 0.1 | FALSE | America/New_York | 2024-03-18 | 2027-01-02 | New Jersey | United States | North America | Cedar Cottage |
| Munn | Munn_Woods | bw | 3327 | 42.02524 | -93.67468 | 0.1 | FALSE | America/Chicago | 2024-03-11 | 2027-01-02 | Iowa | United States | North America | BirdNET-Pi - Munn Woods |
| Munn | Munn_Woods | pi | 1 | 42.02530 | -93.67470 | 0.1 | FALSE | America/Chicago | 2024-02-28 | NA | Iowa | United States | North America | NA |

------------------------------------------------------------------------

  

- ### Step 4: Ready to download some data

  
  
