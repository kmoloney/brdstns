
###--- Index for  functions
# 0) STATION DIRSET
# 1) STATION ID
# 2) STATION DB ENTRY
# 3) STATION NAME
###---

###--------------------
###-- STATION DIRSET: function to create new directories for a station added to stations.csv
###--------------------

###-----------------------
###-- Stn_dirset: Create new directories for a station added to stations.csv
###-----------------------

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

###--------------------
###-- STATION ID: functions to retrieve a station's ID entry in 'stations.csv'
###--------------------

  ##-----------------------
  ##-- Stn_id_p & Stn_id: Retrieves stations ID from 'stations.csv' file
  ##-----------------------

#' Get ID value for a bird listening station
#'
#'  A station's ID is pulled from *'stations.csv'*, the stations database file, using a parameter list as the argument.  Required parameters in the list for this function are the stations KEY value *'mystnkey'* and its SOURCE *'mysrc'*
#'
#' @param myparms Parameters setting station and source for other functions using a parameter list as an argument
#' @param mssgs Boolean determining if station information is printed to the console. The default, when set to *TRUE*, produces a printout, when *False* it does not.
#'
#' @seealso
#' - [stn_id()] same function using explicit arguments instead of using parameter list argument
#' - [stns_p()] for information on the structure of the parameter list file
#'
#' @returns Station ID
#' @export
#'
#' @examples
stn_id_p<-function(myparms,mssgs=TRUE){
  stn_id(myparms$mystnkey,myparms$mysrc,stnsf=myparms$mystnsf,mssgs=TRUE)
}

#' Get ID value for a bird listening station
#'
#' A station's ID is pulled from *'stations.csv'*, the stations database file, using the station's KEY *'mykey'* and SOURCE *'mysrc'* values.
#'
#' @param mykey station key which is used to pull the full station name from the "stations.csv" file. Usually station name or shortened station name. See 'stn_station_p()' for details.
#' @param mysrc  Station type for data, i.e., "puc", "bw" or "pi
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#' @param mssgs Boolean determining if station information is printed to the console. The default, when set to *TRUE*, produces a printout, when *False* it does not.
#'
#' @seealso
#' - [stn_id_p()] the same bacic function using a parameter list argument instead of individual parameters as arguments
#'
#'
#' @returns Station ID
#' @export
#'
#' @examples
#' stn_id("Munn","pi")

stn_id<-function(mykey,mysrc,stnsf="",mssgs=TRUE){

   stn_stn(mykey,mysrc,stnsf,mssgs=FALSE)->thestn
  if(!is.data.frame(thestn)){
    return(0)
  }
  stn_stn(mykey,mysrc,stnsf,mssgs=FALSE)->thestn
if(mssgs) cat(paste0('The ID for the station with a KEY of "', mykey, '" and a SRC of "',mysrc,'" is ',thestn$id,'\n'))
  myid=thestn$id
}


###-----------------------
###-- Stn_id_newpi: Sets ID for new station to the current "pi" station max ID +1
###-----------------------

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


###--------------------
###-- STATION DB ENTRY: functions to retrieve a station's entry in 'stations.csv'
###--------------------


#' Retrieves a stations database entry for a bird listening station
#'
#' Retrieves an entry for a station with a parameter list as argument. See *'stn_stn_p()'* for detailed information on the parameter lists used in the *'brdstns'* package.
#'
#' @param myparms Parameters setting station and source for other functions using a parameter list as an argument
#' @param mssgs Boolean determining if station information is printed to the console. The default, when set to *TRUE*, produces a printout, when *False* it does not.
#'
#' @seealso
#' - [stn_stn()] the same bacic function using a parameter list argument instead of individual parameters as arguments
#' - [stns_p()] for information on the structure of the parameter list file
#'
#'
#' @returns The station entry from *'stations.csv'*
#' @export
#'
#' @examples
stn_stn_p<-function(myparms,mssgs=TRUE){
  stn_stn(mykey=myparms$mystnkey,mysrc=myparms$mysrc,stnsf=myparms$mystnsf,mssgs=mssgs)
}

#' Retrieves a stations database entry for a bird listening station
#'
#' Station entry is retrieved for a unique combination of station KEY *'mykey'* and SRC *'mysrc'*. See *'stn_stn_p()'* for a definition of the function arguments.
#'brdstns package.
#'
#' @param mykey station key which is used to pull the full station name from the "stations.csv" file. Usually station name or shortened station name. See 'stn_station_p()' for details.
#' @param mysrc  Station type for data, i.e., "puc", "bw" or "pi
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#' @param mssgs Boolean determining if station information is printed to the console. The default, when set to *TRUE*, produces a printout, when *FALSE* it does not.
#'
#' @seealso
#' - [stn_stn_p()] the same bacic function using a parameter list argument instead of individual parameters as arguments
#'
#'
#' @returns The station entry from *'stations.csv'*
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' stn_stn("Munn","pi",stnsf=myfile)
#' stn_stn("Munn","pp",stnsf=myfile)
stn_stn<-function(mykey,mysrc,stnsf="",mssgs=TRUE){
  thestn=NA
  if( stns_db_chk(stnsf=stnsf)){
    if(stns_stn_chk(mykey,mysrc,stnsf)){
      mystns<-stns_db(stnsf=stnsf)
      thestn=mystns[mystns$Stn_key==mykey & mystns$Src==mysrc,]
      if(mssgs) str(thestn)
    } else {
      thestn=0
      cat(paste0('Warning: A station with KEY of "', mykey, '" and a source of \"',mysrc,'\" was not found in the stations database\n'))
  #    return(thestn)
    }
  }
  thestn=thestn
}

###--------------------
###-- STATION NAME: functions to retrieve  station name from stations.csv
###--------------------

  ###-----------------------
  ###-- Stn_station_p: Extracts a full station name using parameter list
  ###-----------------------

#' Get full station name using parameter list as argument
#'
#' Extracts a full station name from a locally stored "station.csv" database file using values for the key ('*Stn_key*') and src ('*Src*') associated with the unique station
#'
#' @param myparms  List containing station parameters set with 'bw_parmlist()'
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#'
#'@seealso
#' - [stns_db()] for information on the variables in the stations database file.
#' - [stns_p()] for information on the parameter list ('myparms') argument
#' - [stn_station()] which produces the same output as *'stn_station_p()'* but does not use a parameter list as an argument
#' @returns Full station name: the '*Station*' variable in the 'stations.csv' database
#' @export
#'
#' @examples
#' ##----------------------------
#' ##---- set up parameters for function call
#' ##----------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p("Cedar","puc")
#' str(myparms)
#' ##----------------------------
#' ##---- station entry found in stations database
#' ##----------------------------
#' stn_station_p(myparms,stnsf=mystns)
#' ##----------------------------
#' ##---- The stations database file is not found
#' ##----------------------------
#' stn_station_p(myparms,stnsf="dummy")
#' ##----------------------------
#' ##---- station entry not found in stations database
#' ##----------------------------
#' myparms=stns_p("Cedars","puc")
#' stn_station_p(myparms,stnsf=mystns)
#'
stn_station_p <- function(myparms,stnsf=""){
  if(stnsf=="")stnsf=myparms$mystnsf
  if(file.exists(stnsf)){
    if(stns_stn_chk_p(myparms,stnsf)){
      tmpStns<-stns_db_p(myparms,stnsf)
      thestation=tmpStns$Station[tmpStns$Stn_key==myparms$mystnkey & tmpStns$Src==myparms$mysrc]
    } else {
      thestation=myparms$mystnkey
      print(paste("Station not found in stations file \'",stnsf,"\'",sep=""))
      print(paste("Setting station name to \"" ,myparms$mystnkey , "\" using 'myparms$Stn_key' ",sep=""), quote = FALSE)
      return(thestation)
    }
    return(thestation[1])
  } else {
    print(paste("Station file \'",stnsf, "\' not found. ",sep=""), quote = FALSE)
    print(paste("Setting station name to \"",myparms$mystnkey, "\" using the station key value 'myparms$mystnkey' ",sep=""), quote = FALSE)
    return(myparms$mystnkey)
  }
}

  ###-----------------------
  ###-- Stn_station: Extracts a full station name using individual arguments
  ###-----------------------

#' Get full station name
#'
#' Extracts a full station name from a locally stored "station.csv" database file using values for the key ('*Stn_key*') and src ('*Src*') associated with the unique station
#'
#'
#' @param mystnkey Short station name ('Stn_key' in stations database)
#' @param mysrc Station src which can be "puc", "bw" or "pi"
#' @param myroot Root directory below which all output is stored. The default value is "Aviary"
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#'
#' @returns Full station name: the '*Station*' variable in the 'stations.csv' database
#' @export
#'
#' @seealso
#' - [stn_station_p()] which produces the same output as *'stn_station_p()'* but uses a parameter list as an argument
#' - [stns_db()] for information on the variables in the stations database file.
#'
#' @examples
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' stn_station("Cedar","puc",stnsf=mystns)
#' stn_station("XX","puc",stnsf=mystns)
#' stn_station("Cedar","bw",stnsf=mystns)
stn_station<-function(mystnkey,mysrc,myroot="",stnsf=""){
  myparms=stns_p(mystnkey = mystnkey,mysrc = mysrc,myroot = myroot,mystnsf = stnsf)
  stn_station_p(myparms)
}

