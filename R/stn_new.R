
###########################################################
###--- Index for functions obtaining a dataframe (one row) for a listening station from
###---  either a SQLite database (PI stations) or from Birdweather.com (PUC or BW data)
###########################################################
##-----------------------
##---  STN_GQL
##-----------------------
# 1) STN_NEW_GQL: Download and format a bird listening station information using GraphQL for a "puc" and "bw" station
# 2) STN_DWN_GQL: Download bird listening station information for "puc" or "bw"
##########################
##-----------------------
##---  STN_SQL
##-----------------------
# 1) STN_NEW_SQL: Get "pi" station info from an SQLite db file obtained from a BirdNET-PI device
##########################

###########################################################
###---------------------###
##---   STN_GQL    -----###
###---------------------###

###-----------
# STN_NEW_GQL: Download and format a bird listening station information using GraphQL for a "puc" and "bw" stations.
###-----------

#' Download, format and add bird listening station information using the GraphQL API for "puc" and "bw" stations.
#'
#' Downloads bird listening station data from birdweather.com using the [GraphQL API](https://app.birdweather.com/api/index.html) and formats it for "stations.csv" database. The [stns_add()] function should be used for saving this information to the "stations.csv" database.
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc station type for data, i.e., "puc", "bw" or "pi" Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value.
#' @param myid An `integer` that is a unique id number for a specific physical bird listening station. The ID number can be obtained from the [birdweather.com](https://app.birdweather.com) website.
#' @param mystation A `character` vector providing a full name for the station if it differs from '`myparms$mykey`'
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See [stns_p()] for more information
#'
#' @returns Downloaded station information in "stations.csv" format
#' @export
#'
#' @seealso
#' - [stns_add()] for adding a station to the "stations.csv" database.
#' -
#'
#' @examples
#' stn_new_gql("Munn","bw",3327)->newstation
#' str(newstation)
#'
stn_new_gql<-function(mykey,mysrc,myid,mystation="", stnsf=""){
  newstation = stn_dwn_gql(myid) # |>
  stn_gql_dfset(newstation) -> newstation
  if(!is.data.frame(newstation))return(0)
  if(newstation$id == -999)return(0)
  if(!mystation=="")newstation$Station=gsub(" ", "_", mystation, fixed = TRUE)
  # gsub(" ", "_", theStation, fixed = TRUE)
  newstation$Stn_key=mykey
  if(mysrc=="puc" & newstation$Src=="bw"){
    mysrc="bw"
    warning("Note: Station is \"bw\" not \"puc\".\nNote:Station source was set to \"bw\" \n")
  }
  newstation=newstation
}





###-----------
# STN_DWN_GQL: Download bird listening station information for "puc" or "bw"
###-----------

#' Download bird listening station information using the GraphQL API for "puc" and "bw" stations.
#'
#' The download is done from the [Birdweather.com](https://app.birdweather.com/api/index.html) database files using GraphQL.
#'
#' @param stnid A `numeric` with the ID number of station determined by selecting the station from the Birdweather.com [map](https://app.birdweather.com) or the birdweather app on a phone or tablet.
#'
#' @returns Dataframe with one row containing station information
#' @export
#'
#' @importFrom ghql GraphqlClient Query
#' @importFrom jsonlite fromJSON
##'
#' @examples
#' ##---------------------------
#' ##--  PUC station information downloaded from birdweather.com
#' ##---------------------------
#' stn_dwn_gql(3471)->newStn
#' str(newStn)
#' ##---------------------------
#' ##-- BirdNET-Pi station downloaded from birdweather.com
#' ##---------------------------
#' stn_dwn_gql(4376)->newStn
#' str(newStn)
#'
#'
stn_dwn_gql<-function(stnid){
  link <- 'https://app.birdweather.com/graphql'
  mycon <- GraphqlClient$new(url = link)
  q_vars=stn_gql_argset(stnid)
  theq=stn_gql_q()
  myQ <- Query$new()$query('link', theq)
  try({mycon$exec(myQ$link, variables =q_vars)->result},silent=TRUE)->errorm
  if(inherits(errorm, "try-error")){
    paste("Birdweather does not recognize station ID: \"",stnid,"\" as a legitimate station id number",sep="")
    return(0)
  }
  fromJSON(result,flatten = F)->result
  if(result$data$station$type=="birdnetpi"){
    result$data$station$minConfidence=NA
    result$data$station$minProbability =NA
  }
  if(is.null(result$data$station$minConfidence))result$data$station$minConfidence=NA
  if(is.null(result$data$station$minProbability))result$data$station$minProbability=NA

  newframe<- as.data.frame(result$data$station)
}

###########################################################
###---------------------###
##---   STN_SQL    -----###
###---------------------###

###-----------
# STN_NEW_SQL: Get SQLite station info from db file
###-----------
#' Download, format and add bird listening station information from an SQLite database for a "pi" station.
#'
#' @param mykey station key which is used to pull the full station name from the "stations.csv" file. Usually station name or shortened station name. See 'stn_station_p()' for details.
# #' @param myid ID obtained from birdweather.com
#' @param mysrc station type for data, i.e., "puc", "bw" or "pi"
#' @param mystation Full name of station. Default is ' *mystation*="" ' which sets full name of station to *mykey*
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#' @param myfile File path of database to load.
#'
#' @importFrom lutz tz_lookup_coords
#' @importFrom DBI dbGetQuery dbConnect dbDisconnect
#' @importFrom tidygeocoder reverse_geocode
#' @importFrom RSQLite SQLite
#'
#' @returns Dataframe of one row containing station description based on the station's SQLite database information.
#' @export
#'
#' @examples
#' myname=system.file("extdata/Munn-example.db", package = "brdstns")
#' mystn=system.file("extdata/stations.csv", package = "brdstns")
#' stn_new_sql("Munn","pi",mystation="Munn",stnsf=mystn,myfile=myname)->newstn
#' str(newstn)

stn_new_sql<-function(mykey,mysrc,mystation="",stnsf="",myfile=""){ # mysrc not needed as filled in automatically
  newstation=NA
  lat=NULL
  lon=NULL
  myfile=myfile
  if(myfile==""){
    myfile=file.choose()
  }
  if(!file.exists(myfile)){
    print("Database file not found!")
    return(0)
  }
  con <- dbConnect(SQLite(), myfile )

  dwnstation <- dbGetQuery(con, "SELECT * FROM detections LIMIT 1")

  frstDate<-dbGetQuery(con, "SELECT Date FROM detections ORDER BY Date LIMIT 1")

  lstDate<-dbGetQuery(con, "SELECT Date FROM detections ORDER BY Date DESC LIMIT 1")

  dbDisconnect(con)
  rm(con)

  stn_sql_dfset(dwnstation)->tmpstation

  gps_data <- data.frame(
    lon = c(tmpstation$Lon),
    lat = c(tmpstation$Lat)
  )
  results <- reverse_geocode(
    gps_data,
    lat = lat,
    long = lon,
    method = "arcgis",
    full_results = TRUE,
    quiet=TRUE,
    progress_bar=FALSE
  )

  if(mystation=="")mystation=mykey
  mycont=NA
  if(results$CountryCode=="USA")mycont="North America"
  if(results$CountryCode=="AUS")mycont="Oceania"

  tmpstation$Stn_key   = mykey
  tmpstation$Station   = mystation
  tmpstation$id        = stn_id_newpi(stnsf=stnsf)
  tmpstation$TZone     = tz_lookup_coords(tmpstation$Lat, tmpstation$Lon, method = "accurate")
  tmpstation$dtFirst   = format(date(frstDate$Date), format = "%Y-%m-%d")
  tmpstation$dtLast    = format(date(lstDate$Date), format = "%Y-%m-%d")
  tmpstation$State     = results$Region
  tmpstation$Country   = results$CntryName
  tmpstation$Continent = mycont
  #--- keep returned result from printing to screen
  tmpstation=tmpstation
}

