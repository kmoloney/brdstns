# Package index

## Stations Database Management.

Functions managing and accessing the ‘stations.csv’ file, which contains
information defining each individual bird listening station entered into
the database.

### Database root

Root folder for storing bird listening stations database files and data.
By default the root folder is located in the working directory.

- [`stnsroot`](https://kmoloney.github.io/brdstns/reference/stnsroot.md)
  : Global root folder to hold bird listening station information and
  data

### Add stations

- [`stns_add_p()`](https://kmoloney.github.io/brdstns/reference/stns_add_p.md)
  : Add station to stations' database using a parameter list as an
  argument
- [`stns_add()`](https://kmoloney.github.io/brdstns/reference/stns_add.md)
  : Add station to stations' database using individual arguments
- [`stn_dwn_gql()`](https://kmoloney.github.io/brdstns/reference/stn_dwn_gql.md)
  : Download bird listening station information using the GraphQL API
  for "puc" and "bw" stations.
- [`stn_new_gql()`](https://kmoloney.github.io/brdstns/reference/stn_new_gql.md)
  : Download, format and add bird listening station information using
  the GraphQL API for "puc" and "bw" stations.
- [`stn_new_sql()`](https://kmoloney.github.io/brdstns/reference/stn_new_sql.md)
  : Download, format and add bird listening station information from an
  SQLite database for a "pi" station.

### Access stations database

- [`stns_db_p()`](https://kmoloney.github.io/brdstns/reference/stns_db_p.md)
  : Get listening station database using a parameter list as an argument
- [`stns_db()`](https://kmoloney.github.io/brdstns/reference/stns_db.md)
  : Get listening stations database using individual arguments
- [`stns_db_chk()`](https://kmoloney.github.io/brdstns/reference/stns_db_chk.md)
  : Check if stations database file exists
- [`stns_fp()`](https://kmoloney.github.io/brdstns/reference/stns_fp.md)
  : Set path and filename to stations database file

### Check database entries

- [`stns_id_chk()`](https://kmoloney.github.io/brdstns/reference/stns_id_chk.md)
  : Check if station ID exists in the stations database
- [`stns_iso_date()`](https://kmoloney.github.io/brdstns/reference/stns_iso_date.md)
  : Check if character vector is in proper date format
- [`stns_stn_chk_p()`](https://kmoloney.github.io/brdstns/reference/stns_stn_chk_p.md)
  : Check if station entry exists in stations' database using a
  parameter list as an argument
- [`stns_stn_chk()`](https://kmoloney.github.io/brdstns/reference/stns_stn_chk.md)
  : Check if station entry exists in stations' database using individual
  arguments
- [`stns_stnkey_chk()`](https://kmoloney.github.io/brdstns/reference/stns_stnkey_chk.md)
  : Check if station KEY exists

## Individual Station Information and Access

Functions for accessing and setting entries for individual listening
stations from the stations database.

### Get station information

- [`stn_dfentry()`](https://kmoloney.github.io/brdstns/reference/stn_dfentry.md)
  : Get a listening station's database entry as a single row dataframe
  from the stations database
- [`stn_coord()`](https://kmoloney.github.io/brdstns/reference/stn_coord.md)
  : Gets Lat/Lon coordinates for a listening station
- [`stn_dfrow()`](https://kmoloney.github.io/brdstns/reference/stn_dfrow.md)
  : Get the row number of a listening station in the stations database
- [`stn_dtFirst()`](https://kmoloney.github.io/brdstns/reference/stn_dtFirst.md)
  : Get first detection date for a data station from the indicated
  source
- [`stn_dtLast()`](https://kmoloney.github.io/brdstns/reference/stn_dtLast.md)
  : Get the last detection date for a bird listening station listed in
  the stations database
- [`stn_geof()`](https://kmoloney.github.io/brdstns/reference/stn_geof.md)
  : Get the geofence value for a listening station from the stations
  database
- [`stn_id_p()`](https://kmoloney.github.io/brdstns/reference/stn_id_p.md)
  : Get the ID value for a bird listening station from the stations
  database using a parameter list as an argument
- [`stn_id()`](https://kmoloney.github.io/brdstns/reference/stn_id.md) :
  Get the ID value for a bird listening station from the stations
  database using indivdual arguments
- [`stn_station_p()`](https://kmoloney.github.io/brdstns/reference/stn_station_p.md)
  : Get the full listening station name from the stations database using
  a parameter list as the argument
- [`stn_station()`](https://kmoloney.github.io/brdstns/reference/stn_station.md)
  : Get the full listening station name from the stations database using
  individual arguments
- [`stn_sublocs_p()`](https://kmoloney.github.io/brdstns/reference/stn_sublocs_p.md)
  : Get the sublocation setting for a listening station using a
  parameter list as the argument
- [`stn_sublocs()`](https://kmoloney.github.io/brdstns/reference/stn_sublocs.md)
  : Get the sublocation setting for a listening station using individual
  arguments

### Set station information

- [`stn_coord_set()`](https://kmoloney.github.io/brdstns/reference/stn_coord_set.md)
  : Set Lat/Lon Coordinates for a listening station
- [`stn_dtLast_set()`](https://kmoloney.github.io/brdstns/reference/stn_dtLast_set.md)
  : Set the last date recorded for a listening station in the stations
  database
- [`stn_geof_set()`](https://kmoloney.github.io/brdstns/reference/stn_geof_set.md)
  : Set the geofence value for a listening station in the stations
  database

## Getting Detection Data

Download and save detection data from individual listening stations.

### Download/save month of data

- [`dtcts_arch()`](https://kmoloney.github.io/brdstns/reference/dtcts_arch.md)
  : Saves bird detection data to archive folders
- [`dtcts_mo()`](https://kmoloney.github.io/brdstns/reference/dtcts_mo.md)
  : Download a month of listening station data
- [`dtcts_mo_sv()`](https://kmoloney.github.io/brdstns/reference/dtcts_mo_sv.md)
  : Download and save a month of listening station data

### Database queries

- [`gql_dtcts_mo()`](https://kmoloney.github.io/brdstns/reference/gql_dtcts_mo.md)
  : Download one month of detection data from online GraphQL databases
- [`sql_dtcts_mo_p()`](https://kmoloney.github.io/brdstns/reference/sql_dtcts_mo_p.md)
  : Extract month of detection data from a Birdnet-PI SQLite database
  using parameter list
- [`sql_dtcts_mo()`](https://kmoloney.github.io/brdstns/reference/sql_dtcts_mo.md)
  : Extract month of detection data from a Birdnet-PI SQLite database
  using individual arguments
- [`sql_dwn()`](https://kmoloney.github.io/brdstns/reference/sql_dwn.md)
  : Get detection data from BirdNET-PI SQLite database

## Folder and filename paths

### Stations database

- [`stn_fldr()`](https://kmoloney.github.io/brdstns/reference/stn_fldr.md)
  : Create a folder path for storing a bird listening station's data
  based on the station name and source

### Detection data

- [`dtcts_fldr_fnm()`](https://kmoloney.github.io/brdstns/reference/dtcts_fldr_fnm.md)
  : Constructs the filename and path for a station's data files
- [`dtcts_fnm()`](https://kmoloney.github.io/brdstns/reference/dtcts_fnm.md)
  : Constructs the name for a station's data files.

## Parameter List

A list of arguments for database management and downloads.

- [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md) :
  Create a list of arguments for database management and downloads

- [`p_mo_chk()`](https://kmoloney.github.io/brdstns/reference/p_mo_chk.md)
  :

  Check to determine if a value for month in a `stn_p` list is
  acceptable.

- [`p_yr_chk()`](https://kmoloney.github.io/brdstns/reference/p_yr_chk.md)
  :

  Check to determine if the parameter value for year in a `stn_p`
  parmeter list is acceptable.
