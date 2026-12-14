
###########################################################
###--- Index for  functions retrieving and setting values from "stations.csv"
###########################################################
##-----------------------
##---  STN_GQL
##-----------------------
# 1) GQL_ARGSET*: set arguments to download station informaation from Birdweather.com using GRAPHQL
# 2) GQL_DFSET*: set dataframe for station info of one station downloaded from birdweather.com using GraphQL
# 3) GQL_Q*: query to get station info for one station by download from birdweather.com using GraphQL
#------------------------
##########################
##-----------------------
##---  STN_SQL
##-----------------------
# 1) SQL_DFSET*: Set dataframe for PI station entry
#------------------------
##########################
##-----------------------
##---  STN_GENERAL --
##-----------------------
# 1) DIRSET*: create new directories for a station added to stations.csv
# 2) ID_NEWPI*: Sets ID for new station to the current "pi" station max ID +1
#---------------------------------
###########################
###--- *Not exported  --###
###########################

###########################################################
###---------------------###
##---   STN_GQL    -----###
###---------------------###

###-----------
# GQL_ARGSET: set arguments to download station informaation from Birdweather.com using GRAPHQL
###-----------

#' Set arguments for graphQL query for individual station data
#'
#' @param stnid Id number of the station from birdweather.com
#'
#' @returns variables for station query
#' @noRd
#' @examples
stn_gql_argset<-function(stnid){
  vars=list(id=stnid)
}

###-----------
# GQL_DFSET: set dataframe for station info of one station downloaded from birdweather.com using GraphQL
###-----------

#' Sets dataframe from downloaded station data
#'
#' @param mydwn Data for one station downloaded from birdweather.com
#'
#' @importFrom lubridate date
#'
#' @returns Station dataframe for one station
#' @noRd
stn_gql_dfset<-function(mydwn){
  if(!is.data.frame(mydwn)){

    #    print("YES")
    return(0)
  }
  if(mydwn$type=="birdnetpi"){
    mydwn$type="bw"
    theStation=sub("BirdNET-Pi - ", "", mydwn$name)
    theStation=gsub(" ", "_", theStation, fixed = TRUE)
  }
  if(mydwn$type=="puc"){
    theStation=gsub(" ", "_", mydwn$name, fixed = TRUE)
  }
  if(mydwn$type!="birdnetpi" & mydwn$type!="puc" & mydwn$type!="bw") {
    #  return(0)
    #   print("Yes")
    theStation=gsub(" ", "_", mydwn$name, fixed = TRUE)
  }
  myStationOut<- data.frame(
    Stn_key = NA,
    Station = theStation,
    Src=mydwn$type,
    id=as.integer(mydwn$id),
    Lat= mydwn$coords.lat,
    Lon= mydwn$coords.lon,
    GeoF=0.1,
    Sublocs=FALSE,
    TZone=mydwn$timezone,
    dtFirst=format(date(mydwn$earliestDetectionAt), format = "%Y-%m-%d"),
    dtLast=format(date(mydwn$latestDetectionAt), format = "%Y-%m-%d"),
    #format(date(mydwn$Date), format = "%Y-%m-%d")
    State=mydwn$state,
    Country=mydwn$country,
    Continent=mydwn$continent,
    Bw_name=mydwn$name
  )
  if(mydwn$type!="bw" & mydwn$type!="puc"){
    myStationOut$id = -999
    theStation=gsub(" ", "_", mydwn$name, fixed = TRUE)
  }
  myStationOut
}

###-----------
# GQL_Q: query to get station info for one station by download from birdweather.com using GraphQL
###-----------


#' Query for obtaining station data from birdweather.com
#' @noRd
#' @returns
#'
stn_gql_q<-function(){
  myq='query station($id: ID!) {
  station(id: $id) {
    type
    id
    coords {
      lat
      lon
    }
    timezone
    earliestDetectionAt
    latestDetectionAt
    state
    country
    continent
    name
    hasProbabilities
    minConfidence
    minProbability
    portableDetections
    locationPrivacyRadius
    locationPrivacy
  }
}'
}


###########################################################
###---------------------###
##---   STN_SQL    -----###
###---------------------###
###------------------------------------
###--  SQL_DFSET*: Set dataframe for PI station entry
###------------------------------------
#' Set dataframe for PI station
#'
#' @param mydwn Dataframe with one row downloaded from SQLite database for PI station
#'
#' @returns Paritally filled in station information
#' @noRd
#'
#'
stn_sql_dfset<-function(mydwn){
  newstation<- data.frame(
    Stn_key = NA,
    Station = NA,
    Src="pi",
    id= NA,
    Lat= mydwn$Lat,
    Lon= mydwn$Lon,
    GeoF=0.1,
    Sublocs=FALSE,
    TZone=NA,
    dtFirst=NA,
    dtLast=NA,
    State= NA,
    Country=NA,
    Continent=NA,
    Bw_name=NA
  )
}


###########################################################
###---------------------###
##---  STN_GENERAL -----###
###---------------------###
###------------------------------------
###-- DIRSET*: create new directories for a station added to stations.csv
###------------------------------------

#' Creates directories for new stations added to stations.csv database
#'
#' @param mystns dataframe with new stations
#' @param root Root directory for saving data, default is 'Aviary' and should be kept in most cases.
#'
#' @noRd
stn_dirset<-function(mystns,root=""){
  newstation=mystns
  for(i in 1:nrow(newstation)){
    if(root=="")root=stnsroot
    StationName=newstation$Station[i]
    mySrc=newstation$Src[i]
    newRoot=paste(root,StationName,sep="/")
    newRoot=paste(newRoot,paste(StationName,mySrc,sep="-"),sep="/")
    if(!(dir.exists(newRoot))){
      dir.create(file.path(newRoot),recursive = TRUE,showWarnings = FALSE)
      print(paste("New data directory created: ",newRoot,sep=""))
    }
  }
}

###------------------------------------
###-- ID_NEWPI*: Sets ID for new station to the current "pi" station max ID +1
###------------------------------------

#' Get ID number for pi
#'
#' @returns old pi max id plus one
#'
#' @noRd
#'
#' Get ID number for pi
#'
#' @returns old pi max id plus one
#'
#' @noRd
#'
stn_id_newpi<-function(stnsf=""){
  Src=NULL
  newstnum=1
  if( stns_db_chk(stnsf=stnsf)){
    mystns<-stns_db(stnsf=stnsf)
    ##-- increment pi station id by one
    mystns=subset(mystns,Src=="pi")
    if(nrow(mystns)!=0)  {
      if(!is.infinite(max(mystns$id))){newstnum=max(mystns$id)+1}
    }
  }
  return(newstnum)
}



