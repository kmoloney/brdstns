## Cleared second pass

###--- Index for stations setting checks
# 1) DB:  STATIONS' DATABASE FILE EXISTS
# 2) ID:  STATION ID EXISTS
# 3) SRC: STATION SRC IS RECOGNIZED
# 4) STN: STATION ENTRY EXISTS FOR KEY AND SRC COMBINATION
###---


###-----------------------
###-- DB: Stns_chk_db: Check to see if the Stations.csv FILE is found
###-----------------------

#' Check if stations database file exists
#'
#' Checks to determine if the stations database file exists. Default is to check *'Aviary/brddat/stations.csv'*
#'
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#'
#'
#' @returns Boolean TRUE if the station is found, FALSE if not.
#' @export
#'
#' @examples
#' stns_db_chk()
#' stns_db_chk(stnsf="data/brddat/stations.csv")
#' stns_db_chk("xx")
#' @seealso
#' - [stns_db()] for information on structure of stations database file.
stns_db_chk<-function(stnsf=""){
  if(stnsf=="")stnsf=paste(stnsroot,"brddat/stations.csv",sep="/")
  if (file.exists(stnsf)){
    return(TRUE)
  }
  print(paste("Station file",stnsf,"was not found"))
  return(FALSE)
}


###-----------------------
###-- ID: Stns_chk_id: Check to see if ID exists in stations.csv
###-----------------------

#' Check if station ID exists in the stations database
#'
#' Check to see if a specific station ID exists in the *'stations.csv'* database file
#'
#' @param myid Station ID to check
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See *'stns_p()'* for more information
#'
#' @returns Boolean - TRUE if *'myid'* is found in the stations database file, FALSE if not.
#' @export
#'
#' @seealso
#' - [stns_db()] for information on structure of stations database file.
#'
#' @examples
#' stns_id_chk(1)
#' stns_id_chk(-10)
stns_id_chk<-function(myid,stnsf=""){
  if(stns_db_chk(stnsf=stnsf)){
    tmpStns<-stns_db(stnsf=stnsf)
    myid %in% tmpStns$id
    if(myid %in% tmpStns$id){
  #     print("Station ID number already exists in database")
       return(TRUE)
    }
  }
  return(FALSE)
}

###-----------------------
###-- STNKEY: Stns_stnkey_chk: Check to see if station KEY exists in stations.csv
###-----------------------

#' Check if station KEY exists
#'
#' Check to see if a specific station key exists in the *'stations.csv'* database file
#'
#' @param mykey Stn_key to check in the *'stations.csv'* database file. See *'stns_db()'* for more information.
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See *'stns_p()'* for more information
#'
#' @seealso
#' - [stns_db()] for information on structure of stations database file.
#'
#'
#' @returns Boolean
#' @export
#'
#' @examples
#' stns_stnkey_chk("Munn")
#' stns_stnkey_chk("XXX")
stns_stnkey_chk<-function(mykey,stnsf=""){
  if(stns_db_chk(stnsf=stnsf)){
    tmpStns<-stns_db(stnsf=stnsf)
    if( mykey %in% tmpStns$Stn_key){
    #  print("Station key already exists in database")
      return(TRUE)
    }
  }
  return(FALSE)
}

###-----------------------
###-- SRC: Stns_src_chk: Check to see if station SRC is acceptable
###-----------------------

#' Station SRC is recognized
#'
#' Checks to see that a station sources is "puc","bw" or "pi".  Not available outside of package.
#'
#' @param mysrc Source of data
#'
#' @returns Boolean
#'
#' @noRd
#'
#' @examples
#' stns_src_chk("pi")
#' stns_src_chk("xx")
stns_src_chk<-function(mysrc){
  if(!(mysrc=="puc" || mysrc=="bw" || mysrc=="pi" )){
    cat('Source must be set to "puc","bw" or "pi" \n  ')
    return(FALSE)
  }
  return(TRUE)
}


###-----------------------
###-- STN: Stns_chk_stnp: Check to see if the STATION with station KEY and station SOURCE exits.
###-----------------------

  #---------
  #-- Stns_chk_stnp: parameter list version
  #---------

#' Check if station entry exists in stations' database using a parameter list as an argument
#'
#' Tests for station's existence in *'stations.csv'* based on a specific combination of a station's key *'mykey'* and source *'mysrc'* values. It is a wrapper for the *'stns_stn_chk()'* fucntion that doesn't use a parmeter list as an argument.
#'
#' @param myparms List of parameter values to determine if a specific station is in *'stations.csv'* the stations database file. Necessary parameter values are a station's key value *'mykey'* and source *'mysrc'*.
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#'
#'@seealso
#' - [stns_stn_chk()] is the same function using simple arguments instead of a list of parameters.
#' - [stns_p()] for information on the parameter list ('myparms') argument
#' - [stns_db()] for information on the variables in the stations database file.
#'
#' @returns Logical TRUE if entry exists in 'stations.csv' database and FALSE if doesn't.
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' myparms<-stns_p("Cedar","puc")
#' str(myparms)
#' stns_stn_chk_p(myparms,stnsf=myfile)
#' myparms$mykey="XXX"
#' stns_stn_chk_p(myparms,stnsf=myfile)
stns_stn_chk_p<-function(myparms,stnsf=""){
  stns_stn_chk(myparms$mykey,myparms$mysrc,stnsf=stnsf)
}

  #---------
  #-- Stns_chk_stn: individual argument version
  #---------


#' Check if station entry exists in stations' database using individual arguments
#'
#' Tests for station's existence in *'stations.csv'* based on a specific combination of a station's key *'mykey'* and source *'mysrc'* values.
#'
#' @param mykey station key which is a short name used to identify a specific bird song listening station.
#' @param mysrc station source which is source providing a bird listening station's downloaded data. This can be "puc","bw" or "pi".
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#'
#' @returns Logical TRUE if entry exists in 'stations.csv' database and FALSE if doesn't.
#' @export
#'
#'@seealso
#' - [stns_p()] for information on the parameter list ('myparms') argument
#' - [stns_db()] for information on the variables in the stations database file.
#' - [stns_stn_chk_p()] which provides a wrapper for this function using a parameter list as an argument.
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' stns_stn_chk("Cedar","puc",stnsf=myfile)
#' stns_stn_chk("XXX","puc",stnsf=myfile)
#' stns_stn_chk("Cedar","XXX",stnsf=myfile)
#' stns_stn_chk("Cedar","puc",stnsf="XXX")
#'
stns_stn_chk<-function(mykey,mysrc,stnsf=""){
  if(stns_db_chk(stnsf=stnsf)){
    tmpStns<-stns_db(stnsf=stnsf)
    if(nrow(tmpStns[tmpStns$Stn_key==mykey & tmpStns$Src==mysrc,])){
       return(TRUE)
    }
  }
 return(FALSE)
}
