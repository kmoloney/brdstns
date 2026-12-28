#### Pass number 2: seems complete

###--- Index for functions to load stations database file
# 1) STNS_DB: individual and arguments version
# 2) STNS_DB_P: parameter list version
###---

###--------------------
###-- STATION DB: Load 'stations.csv' the stations database file "stations.csv"
###--------------------

###-----------------------
###-- Stns_db: individual arguments version for loading stations database file
###-----------------------

#' Get listening stations database using individual arguments
#'
#' Loads information for the bird listening stations that have been added to the "stations.csv " database by the [stns_add()] or [stns_add_p()] functions.
#'
#' **The database contains the following information:**
#' - `Stn_key`: a `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' - `Station`: a `character` vector providing the full name of the station (spaces are indicated by underscores). This value is used to name a subfolder under the stations root containing data for the station, in combination with the `Src` value, i.e., `*'stnsroot/Station-src'*`
#' - `Src`: a short `character` vector of the data source type being used. *Possible values are:*
#'   - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#'   - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#'   - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' - `id`: An `integer` that is a unique id number for a specific physical bird listening station.
#'   - *"puc"* station ids are set by the maintainers of Birdweather.com and obtained from the birdweather phone/tablet app, [map](https://app.birdweather.com) or [database](https://app.birdweather.com/data).
#'   - *"pi"* station ids are set by either [stns_add()] or [stns_add_p()] when adding a pi station to *'stations.csv'", the stations database file.
#'   - *"bw"* station ids are set by the maintainers of Birdweather.com and obtained from the birdweather [map](https://app.birdweather.com) or [database](https://app.birdweather.com/data).
#' - `Lat`: a `number` providing the latitude for the station.
#' - `Lon`: a `number` providing the longitude for the station.
#'   - *Lat* and *Lon* coordinates for BirdNET-PI stations are initially obtained from settings in BirdNET-PI on the Raspberry-PI host device. Coordinates for PUC stations are reported by the onboard GPS. Coordinates in the "stations.csv" file can be changed to more appropriate values when need using [stn_coord_set()].
#' - `GeoF`: a `number` that defines a rectangular geofence around the (Lat,Lon) pair for a station.
#' - `Sublocs`: Boolean set to `TRUE` or `FALSE`. `FALSE` is the default.
#'    - Only relevant for stations that report from multiple locations (primarily PUCs). If Subloc is TRUE then there should be an entry in a "locations.csv" file for each separate location to be analyzed with appropriate geofencing. Locations functionality will be implemented in a package not yet released.
#' - `TZone`: a `character` vector giving the time zone of the station. This is set automatically from the Lat/Lon coordinates when the station is added to the stations database file.
#' - `dtFirst`: a `character` variable with the ISO 8610 date (YYYY-MM-DD) of the first reported observation.
#' - `dtLast`: a `character` variable with the ISO 8610 date (YYYY-MM-DD) of the last reported observation at the time station was added to the database.
#'
#' *Database entries of a purely informational nature:*
#' - `state`: a `character` variable giving the state where the station is located.
#' - `country`: a `character` variable giving the country where the station is located.
#' - `continent`: a `character` variable giving the continent where the station is located (when available).
#' - `Bw_name`: a `character` vector with the name for the station in the Birdweather database.
#'   - Bw_names for PUC stations are simple names set by the station owner. If the owner doesn't specify a name it is simply the station ID number.
#'   - Bw_names  for BirdNET-PI stations are given by station owner and a prefix of "BirdNET-Pi - " is added as a prefix by the Birdweather site for "bw" data.
#'
# **Example 'stations.csv' data table**
# \tabular{cccccccccccccc}{
#   **Stn_key** \tab **Station** \tab **Src** \tab **id** \tab **Lat** \tab **Lon** \tab **GeoF** \tab **Sublocs** \tab **TZ** \tab **Bw_name**\cr
#  Munn \tab 	Munn \tab 	pi \tab 	1	 \tab 42.0253 \tab 	-93.6747 \tab 	0.001 \tab FALSE	\tab US/CENTRAL \tab NULL\cr
#  Cedar	\tab Cedar_Cottage \tab 	puc	\tab 3471	\tab 40.6566 \tab 	-74.328	\tab 0.001	\tab FALSE \tab 	US/EASTERN	\tab Cedar Cottage \cr
#  NSW		\tab NSW	\tab 	bw		\tab 4376	\tab 	-33.6919	\tab 	150.5283	\tab 	0.01		\tab FALSE	\tab 	Australia/NSW		\tab BirdNET-Pi - Faulconbridge, NSW, Australia \cr
# }
#

#' @importFrom utils read.csv
#'
#' @return Dataframe containing listening station information. The data in the database provide the key to downloading data for bird listening stations.
#' @export
#'
#'@seealso
#' - [stns_add()]
#' - [stns_add_p()]
#'
#' @param stnsf a `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv".
#' @param mssgs a `boolean` variable determining if the database structure is printed to the console. The default value is FALSE.
#'
#' @examples
#'
#' ##--------------------------
#' ##--- List stations database file structure
#' ##--------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' stns_db(stnsf=mystns,mssgs=TRUE)
#' ##--------------------------
#' ##--- Get stations database and list key information
#' ##--------------------------
#' stns_db(stnsf=mystns)->Mystations
#' head(Mystations[,1:11])
#' ##--------------------------
#' ##--- List secondary information
#' ##--------------------------
#' head(Mystations[,12:15])
#'
stns_db <- function(stnsf="",mssgs=FALSE){
  if(stnsf=="")stnsf=paste(brdstns::stnsroot,"brddat/stations.csv",sep="/")
  if (file.exists(stnsf)){
    bbstns  <- read.csv(stnsf)
    if(mssgs)str(bbstns)
    #  return(bbstns)
  } else {   print(paste("The station database file was not found: ",stnsf))
    print("Set working directory so that the file is available")
    print("See help for '?stns_db' to learn how to set up the stations file")
    bbstns=NULL
  }
  #return(0)
  mystns=bbstns
}




###-----------------------
###-- Stns_db_p: parameter list version for for loading stations database file
###-----------------------


#' Get listening station database using a parameter list as an argument
#'
#' Loads information for the bird listening stations that have been added to the "stations.csv " database by the [stns_add()] or [stns_add_p()] functions.
#'
#' **The database contains the following information:**
#' - `Stn_key`: a `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' - `Station`: a `character` vector providing the full name of the station (spaces are indicated by underscores). This value is used to name a subfolder under the stations root containing data for the station, in combination with the `Src` value, i.e., `*'stnsroot/Station-src'*`
#' - `Src`: a short `character` vector of the data source type being used. *Possible values are:*
#'   - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#'   - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#'   - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' - `id`: An `integer` that is a unique id number for a specific physical bird listening station.
#'   - *"puc"* station ids are set by the maintainers of Birdweather.com and obtained from the birdweather phone/tablet app, [map](https://app.birdweather.com) or [database](https://app.birdweather.com/data).
#'   - *"pi"* station ids are set by either [stns_add()] or [stns_add_p()] when adding a pi station to *'stations.csv'", the stations database file.
#'   - *"bw"* station ids are set by the maintainers of Birdweather.com and obtained from the birdweather [map](https://app.birdweather.com) or [database](https://app.birdweather.com/data).
#' - `Lat`: a `number` providing the latitude for the station.
#' - `Lon`: a `number` providing the longitude for the station.
#'   - *Lat* and *Lon* coordinates for BirdNET-PI stations are initially obtained from settings in BirdNET-PI on the Raspberry-PI host device. Coordinates for PUC stations are reported by the onboard GPS. Coordinates in the "stations.csv" file can be changed to more appropriate values when need using [stn_coord_set()].
#' - `GeoF`: a `number` that defines a rectangular geofence around the (Lat,Lon) pair for a station.
#' - `Sublocs`: Boolean set to `TRUE` or `FALSE`. `FALSE` is the default.
#'    - Only relevant for stations that report from multiple locations (primarily PUCs). If Subloc is TRUE then there should be an entry in a "locations.csv" file for each separate location to be analyzed with appropriate geofencing. Locations functionality will be implemented in a package not yet released.
#' - `TZone`: a `character` vector giving the time zone of the station. This is set automatically from the Lat/Lon coordinates when the station is added to the stations database file.
#'   - Names for PUC stations are simple names set by the station owner. If the owner doesn't specify a name it is simply the station ID number.
#'   - Names for BirdNET-PI stations are given by station owner and a prefix of "BirdNET-Pi - " is added as a prefix by the Birdweather site for "bw" data.
#' - `dtFirst`: a `character` variable with the ISO 8610 date (YYYY-MM-DD) of the first reported observation.
#' - `dtLast`: a `character` variable with the ISO 8610 date (YYYY-MM-DD) of the last reported observation at the time station was added to the database.
#'
#' *Database entries of a purely informational nature:*
#' - `state`: a `character` variable giving the state where the station is located.
#' - `country`: a `character` variable giving the country where the station is located.
#' - `continent`: a `character` variable giving the continent where the station is located (when available).
#' - `Bw_name`: a `character` vector with the name for the station in the Birdweather database.
#'
#' @importFrom utils read.csv
#'
#' @return Dataframe containing listening staton parameters
#' @export
#'
#'@seealso
#' - [stns_db()] provides the same functionality as 'stns_db_p()'
#' - [stns_add()]
#' - [stns_add_p()]
#'
#' @param myparms Parameter list.  The key variable is *'myparms$mystnsf'*
#' @param stnsf path to stations database file
#' @param mssgs a `boolean` variable determining if the database structure is printed to the console. The default value is FALSE.
#'
#' @examples
#' ##--------------------------
#' ##--- List stations database file structure
#' ##--------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p("Munn","bw")
#' stns_db_p(myparms,stnsf=mystns,mssgs=TRUE)
#' ##--------------------------
#' ##--- Get stations database and list key information
#' ##--------------------------
#' Mystations=stns_db_p(myparms,stnsf=mystns)
#' head(Mystations[,1:11])
#' ##--------------------------
#' ##--- List secondary information
#' ##--------------------------
#' head(Mystations[,12:15])
#'
stns_db_p <- function(myparms,stnsf="",mssgs=FALSE){
  if(stnsf=="")stnsf=myparms$mystnsf
  if (file.exists(stnsf)){
    bbstns  <- read.csv(stnsf)
    if(mssgs)str(bbstns)
  } else {   print(paste("The station database file was not found: ",stnsf))
    print("Set working directory so that the file is available")
    print("See help for '?stns_db' to learn how to set up the stations file")
    bbstns=NULL
  }
  mystns=bbstns
}
