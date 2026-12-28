## pass 2: all ok with 1 and 2

###########################################################
###--- Index for  functions retrieving and setting values from "stations.csv"
###########################################################
# 1) COORDINATES - LAT/LON
#      1a) STN_COORD:     Get LAT/LON Coordinates for a station
#      1b) STN_COORD_SET: Set LAT/LON Coordinates for a station
# 2) dtFIRST: get first observation date for a station's detection data from the "stations.csv" database
# 3) dtLAST:  get last observation date for a station's detection data from the "stations.csv" database
#      3a) STN_dtLAST: function to get latest detection date for a station in "stations.csv".
#.     3b) STN_dtLAST_SET: function to set latest detection date for a station in "stations.csv".
# 4) ID:  get ID number for station
#     4a) STN_ID_P: parameterized function to retrieve a station's ID entry from 'stations.csv'
#     4b) STN_ID: individual argument function to retrieve a station's ID entry in 'stations.csv'
# 5) GEOFENCE - GeoF setting
#      5a) STN_GEOF: get geofence parameter
#      5b) STN_GEOF_SET: function to set new GeoF value for a station in "stations.csv"
# 6) DFROW: row number of station in the "stations.csv" database
# 7) DFENTRY: get row for a station's data from the "stations.csv" database
# 8) STATION: get full name of station from the "stations.csv" database
#      8a) STN_STATION_P: Extracts a full station name using parameter list
#      8b) STN_STATION: Extracts a full station name using individual arguments
# 9) SUBLOCS: get status of sublocation setting for a station
###########################################################

###############################
#### COORDINATES  - LAT/LON
###############################

###--------------------
###-- STN_COORD: Get LAT/LON Coordinates for a station
###--------------------

#' Gets Lat/Lon coordinates for a listening station
#'
#' Gets coordinates for a bird listening station from the "stations.csv" filed and returns them as a list.
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' @param mysrc A short `character` vector of the data source type being used. *Possible values are:*
#' - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#' - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#' - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#'
#' @returns A `dataframe(mykey,mysrc,Lat,Lon)`
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' print(stn_coord("Munn","pi",stnsf=myfile))
#'
stn_coord<-function(mykey,mysrc,stnsf=""){
  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->myInfo
  if(is.numeric(myInfo))return(0)
  coords=data.frame(Key=mykey,Src=mysrc,Lat=as.numeric(myInfo$Lat),Lon=as.numeric(myInfo$Lon))
}

###--------------------
###-- STN_COORD_SET: function to new Lat/Lon values for a station in "stations.csv"
###--------------------

#' Set Lat/Lon Coordinates for a listening station
#'
#' Changes Lat/Lon coordinates for a listening station in the "stations.csv" stations' database and saves the results to disk.
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc A `character` vector providing a station type for data, i.e., "puc", "bw" or "pi". Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value.
#' @param mylat A `numeric` containing the updated latitude for a bird listening station. Values must between -90 and 90 degrees, inclusive. The default value of `-200` will prevent updating `Lat`.
#' @param mylon A `numeric` containing the updated longitude for a bird listening station. Values must between -180 and 180 degrees, inclusive.  The default value of `-200` will prevent updating `Lon`.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs  A `boolean` variable determining if function messages are printed to the console. The default value is `TRUE`.
#' @param mychoice An `integer` used to set an *a priori* response to the function's YES/NO menu regarding whether the current station's Lat/Lon values should be overwritten on disk.
#'  A value of `0` will trigger the console menu. A value of `1` will give the response of YES to the menu dialogue and will save the updated Lat/Lon values to the listening stations' database file "stations.csv". Any other value will prevent the original "stations.csv" file from being overwritten.
#'
#' @importFrom knitr kable
#' @importFrom tools file_path_sans_ext file_ext
#' @importFrom utils flush.console write.csv
#'
#' @returns Table of before and after Latitudes and Longitudes.
#' @export
#'
#' @examples
#' \dontshow{
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#'
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#'  dir.create("Aviary/brddat",recursive=TRUE)
#' file.copy(from = mystns, to = "Aviary/brddat/stations.csv", overwrite = TRUE)
#' }
#' stn_coord_set("Munn","pi",mylat=32,mychoice=2)
#' stn_coord_set("Munn","pi",mylat=32,mychoice=1)
#' \dontshow{
#' unlink("Aviary",recursive=TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
stn_coord_set<-function(mykey,mysrc,mylat=-200,mylon=-200,stnsf="",mssgs=TRUE,mychoice=0){
  #------------------------
  #--- Get stations database
  #------------------------
  mystns=stns_db(stnsf)
  #------------------------
  #--- Get station info as one row dataframe
  #------------------------
  therow=stn_dfrow(mykey,mysrc,stnsf=stnsf )
  if(therow==0){
    cat('"Station not found in "stations.csv" file.\n')
    return(0)
  }
  #------------------------
  #--- Set new Lat/Lon and prepare report
  #------------------------
  orig=mystns[therow,]
  orig <- orig[c("Lat", "Lon")]

  if(mylat>=-90 & mylat<=90)mystns$Lat[therow]=mylat
  if(mylon>=-180 & mylon<=180)mystns$Lon[therow]=mylon

  new=mystns[therow,]
  new <- new[c("Lat", "Lon")]
  #------------------------
  #--- Report changes
  #------------------------
  myrep=""
  if(mssgs)myrep=stns_sv_rep(orig,new,mykey,mysrc,"coordinates")
  #------------------------
  #--- Save results? (and make backup)
  #------------------------
  stns_sv(mystns,mychoice=mychoice,mssg="Updated Lat/Lon coordinates not saved.",stnsf=stnsf)
  #------------------------
  #--- Return report
  #------------------------
  myrep=myrep
}

###############################
#### dtFIRST
###############################

###--------------------
###-- STN_dtFIRST: function to earliest detection date for a station in "stations.csv"
##----------------
## NO PARAMETERIZED VERSION
###--------------------

#' Get first detection date for a data station from the indicated source
#'
#' The first date is  obtained from the information available at the time of adding the station.
#'
#' @param mykey mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' @param mysrc A short `character` vector of the data source type being used. *Possible values are:*
#' - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#' - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#' - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs A `boolean` variable determining if function messages are printed to the console. The default value is FALSE.
#'
#'
#' @returns A `character` vector of a date in ISO 8601 date format, e.g., "2024-03-10"
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' stn_dtFirst("Munn","pi",stnsf=myfile,mssgs=TRUE)
stn_dtFirst<-function(mykey,mysrc,stnsf="",mssgs=FALSE){
  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->myInfo
  if(is.numeric(myInfo))return(0)
  if(mssgs){

    cat('"',myInfo$dtFirst,'" is the first detection date for the station "',mykey,'" with a data source of "',mysrc,'"\n',sep="")
  }
  dtFirst=myInfo$dtFirst
}

###############################
#### dtLAST: get last observation date
###############################

###--------------------
###-- STN_dtLAST: function to latest detection date for a station in "stations.csv".
##----------------
## NO PARAMETERIZED VERSION
###--------------------


#' Get the last detection date for a bird listening station listed in the stations database
#'
#' The last date is initially obtained from the information available at the time of adding the station. It will be updated when data is downloaded from a later date.
#'
#' @param mykey mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' @param mysrc A short `character` vector of the data source type being used. *Possible values are:*
#' - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#' - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#' - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs A `boolean` variable determining if function messages are printed to the console. The default value is FALSE.
#'
#' @returns A `character` vector of a date in ISO 8601 date format, e.g., "2024-03-10"
#'
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' stn_dtLast("Munn","pi",stnsf=myfile,mssgs=TRUE)

stn_dtLast<-function(mykey,mysrc,stnsf="",mssgs=FALSE){
  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->myInfo
  if(is.numeric(myInfo))return(0)
  if(mssgs){
    cat('"',myInfo$dtLast,'" is the last detection date for the station "',mykey,'" with a data source of "',mysrc,'"\n',sep="")
  }
  dtLast=myInfo$dtLast
}

###--------------------
###-- STN_dtLAST_SET: function to set latest detection date for a station in "stations.csv".
##----------------

#' Set the last date recorded for a listening station in the stations database
#'
#' Changes the last date available for a listening station in the "stations.csv" stations' database and saves the results to disk. See [stns_db] for more information.
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc A `character` vector providing a station type for data, i.e., "puc", "bw" or "pi". Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value.
#' @param mydtLast A `date` that is the latest date in the "stations.csv" file for the station.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs  A `boolean` variable determining if function messages are printed to the console. The default value is `TRUE`.
#' @param mychoice An `integer` used to set an *a priori* response to the function's YES/NO menu regarding whether the current station's GeoF value should be overwritten on disk.
#'  A value of `0` will trigger the console menu. A value of `1` will give the response of YES to the menu dialogue and will save the updated Lat/Lon values to the listening stations' database file "stations.csv". Any other value will prevent the original "stations.csv" file from being overwritten.
#'
#' @returns Report of GeoF change as a dataframe
#' @export
#'
#' @examples
#' \dontshow{
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#'
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#'  dir.create("Aviary/brddat",recursive=TRUE)
#' file.copy(from = mystns, to = "Aviary/brddat/stations.csv", overwrite = TRUE)
#' }
#' stn_dtLast_set("Munn","pi",mydtLast="2026-12-14",mychoice=1)
#' stn_dtLast_set("Munn","pi",mydtLast="2026-12-14",mychoice=2)
#' stn_dtLast_set("Munn","pi",mydtLast="1926-12-14",mychoice=1)
#' \dontshow{
#' unlink("Aviary",recursive=TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
#'
stn_dtLast_set<-function(mykey,mysrc,mydtLast,stnsf="",mssgs=TRUE,mychoice=0){
  if(!stns_iso_date(mydtLast)) return(0)
  #------------------------
  #--- Get stations database
  #------------------------
  mystns=stns_db(stnsf)
  #------------------------
  #--- Get row with stations info
  #------------------------
  therow=stn_dfrow(mykey,mysrc,stnsf=stnsf )
  if(therow==0){
    return(0)
  }
  #------------------------
  #--- Set new stLast
  #------------------------
  frstDt=orig=mystns[therow,]
  orig <- orig[c("dtLast")]
  frstDt<-frstDt[c("dtFirst")]
 # mydtLast=format(date(mydtLast), format = "%Y-%m-%d")
 if(as.Date(frstDt$dtFirst)<as.Date(mydtLast)){
   mystns$dtLast[therow]=mydtLast
    #print("YES")
  } else {
   cat('\n"The last date to be entered into the stations\' database \nis not greater than the first date recorded by the station."\n')
    return(0)
  }

  new=mystns[therow,]
  new <- new[c("dtLast")]
  #------------------------
  #--- Report changes
  #------------------------
  myrep=""
  if(mssgs)myrep=stns_sv_rep(orig,new,mykey,mysrc,"geofence")
  #------------------------
  #--- Save results? (and make backup)
  #------------------------
  stns_sv(mystns,mychoice=mychoice,mssg="Updated last date not saved.",stnsf=stnsf)
  #------------------------
  #--- Return report
  #------------------------
  #  myrep=myrep
}


###############################
#### ID:  get ID number for station
###############################

###--------------------
###-- STN_ID_P: parameterized functions to retrieve a station's ID entry in 'stations.csv'
###--------------------

##-----------------------
##-- Stn_id_p & Stn_id: Retrieves stations ID from 'stations.csv' file
##-----------------------

#' Get the ID value for a bird listening station from the stations database using a parameter list as an argument
#'
#'  A station's ID is pulled from *'stations.csv'*, the stations database file, using a parameter list as the argument.  Required parameters in the list for this function are the stations KEY value *'mykey'* and its SOURCE *'mysrc'*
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
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p("Munn","pi",mystnsf=myfile)
#' stn_id_p(myparms)
#'
stn_id_p<-function(myparms,mssgs=TRUE){
  stn_id(myparms$mykey,myparms$mysrc,stnsf=myparms$mystnsf,mssgs=mssgs)
}

###--------------------
###-- STN_ID: individual argument function to retrieve a station's ID entry in 'stations.csv'
###--------------------


#' Get the ID value for a bird listening station from the stations database using indivdual arguments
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

  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->thestn
  if(!is.data.frame(thestn)){
    return(0)
  }
  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->thestn
  if(mssgs) cat(paste0('The ID for the station with a KEY of "', mykey, '" and a SRC of "',mysrc,'" is ',thestn$id,'\n'))
  myid=thestn$id
}

###############################
#### GEOFENCE - GeoF setting
###############################

#---------------
#-- STN_GEOF: Individual arguments version
#---------------

#' Get the geofence value for a listening station from the stations database
#'
#' @param mykey  A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' @param mysrc  A short `character` vector of the data source type being used. *Possible values are:*
#' - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#' - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#' - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs A `boolean` variable determining if function messages are printed to the console. The default value is FALSE.
#'
#' @returns The geof value for the station
#' @export
#'
#' @examples
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' stn_geof("Munn","pi",mystns,mssgs=TRUE)
#'
#'
stn_geof<-function(mykey,mysrc,stnsf="",mssgs=FALSE){
  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->myInfo
  if(is.numeric(myInfo))return(0)
  if(mssgs){
    cat('The geofence setting for the station "',mykey,'" with a data source of "',mysrc,'" is: ',myInfo$GeoF,'\n',sep="")
    }
  geof=myInfo$GeoF
}

###--------------------
###-- STN_GEOF_SET: function to set new GeoF value for a station in "stations.csv"
###--------------------

#' Set the geofence value for a listening station in the stations database
#'
#' Changes the GeoF value for a listening station in the "stations.csv" stations' database and saves the results to disk. See [stns_db] for more information.
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc A `character` vector providing a station type for data, i.e., "puc", "bw" or "pi". Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value.
#' @param mygeof A `numeric` that defines a rectangular geofence around the (Lat,Lon) pair for a station.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs  A `boolean` variable determining if function messages are printed to the console. The default value is `TRUE`.
#' @param mychoice An `integer` used to set an *a priori* response to the function's YES/NO menu regarding whether the current station's GeoF value should be overwritten on disk.
#'  A value of `0` will trigger the console menu. A value of `1` will give the response of YES to the menu dialogue and will save the updated Lat/Lon values to the listening stations' database file "stations.csv". Any other value will prevent the original "stations.csv" file from being overwritten.
#'
#' @returns Report of GeoF change as a dataframe
#' @export
#'
#' @examples
#' \dontshow{
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#'
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#'  dir.create("Aviary/brddat",recursive=TRUE)
#' file.copy(from = mystns, to = "Aviary/brddat/stations.csv", overwrite = TRUE)
#' }
#' stn_geof_set("Munn","pi",mygeof=0.2,mychoice=2)
#' stn_geof_set("Munn","pi",mygeof=0.2,mychoice=1)
#' \dontshow{
#' unlink("Aviary",recursive=TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
#'
stn_geof_set<-function(mykey,mysrc,mygeof=-2,stnsf="",mssgs=TRUE,mychoice=0){
  #------------------------
  #--- Get stations database
  #------------------------
  mystns=stns_db(stnsf)
  #------------------------
  #--- Get row with stations info
  #------------------------
  therow=stn_dfrow(mykey,mysrc,stnsf=stnsf )
  if(therow==0){
    return(0)
  }
  #------------------------
  #--- Set new GeoF
  #------------------------
  orig=mystns[therow,]
  orig <- orig[c("GeoF")]

  if(mygeof>=0.0 & mygeof<=1.0){
    mystns$GeoF[therow]=mygeof
  } else {
    cat('\nGeofence value must be between `0` and `1.0`\n')
    return(0)
  }
  new=mystns[therow,]
  new <- new[c("GeoF")]
  #------------------------
  #--- Report changes
  #------------------------
  myrep=""
  if(mssgs)myrep=stns_sv_rep(orig,new,mykey,mysrc,"geofence")
  #------------------------
  #--- Save results? (and make backup)
  #------------------------
  stns_sv(mystns,mychoice=mychoice,mssg="Updated Geofence not saved.",stnsf=stnsf)
  #------------------------
  #--- Return report
  #------------------------
  #  myrep=myrep
}


###############################
#### DFROW: row number of station in the "stations.csv" database
###############################


###--------------------
###-- STN_DFROW: function to retrieve row number of a station in "stations.csv"
###--------------------

#' Get the row number of a listening station in the stations database
#'
#' Retrieves the row of a station's from the stations data base file
#'
#'
#' @param mykey  A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' @param mysrc A short `character` vector of the data source type being used. *Possible values are:*
#' - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#' - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#' - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#'
#' @returns Row number of the station in the stations database file "stations.csv"
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' print(stn_dfrow("Munn","bw",stnsf=myfile))
#'
stn_dfrow<-function(mykey,mysrc, stnsf=""){
  stns_db(stnsf)->dbf
  if(!is.data.frame(dbf))return(0)
  myrow=which(dbf$Stn_key == mykey & dbf$Src==mysrc)
  if(length(myrow)==0){
    cat('"Station not found in "stations.csv" file.\n')
    return(0)
    }
  myrow=myrow
}


###############################
#### DFENTRY: get row for a station's data from the "stations.csv" database
###############################


#' Get a listening station's database entry as a single row dataframe from the stations database
#'
#' Station entry is retrieved for a unique combination of station KEY *'mykey'* and SRC *'mysrc'*.
#'brdstns package.
#'
#' @param mykey station key which is used to pull the full station name from the "stations.csv" file. Usually station name or shortened station name. See 'stn_station_p()' for details.
#' @param mysrc  Station type for data, i.e., "puc", "bw" or "pi
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#' @param mssgs Boolean determining if station information is printed to the console. The default, when set to *TRUE*, produces a printout, when *FALSE* it does not.
#'
#'
#'
#' @returns The station entry from *'stations.csv'*
#' @export
#'
#' @examples
#' myfile <- system.file("extdata/stations.csv", package = "brdstns")
#' stn_dfentry("Munn","pi",stnsf=myfile)
#' stn_dfentry("Munn","pp",stnsf=myfile)
stn_dfentry<-function(mykey,mysrc,stnsf="",mssgs=TRUE){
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
###############################
#### STATION: get full name of station from the "stations.csv" database
###############################


###-----------------------
###-- STN_STATION_P: Extracts a full station name using parameter list
###-----------------------

#' Get the full listening station name from the stations database using a parameter list as the argument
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
      thestation=tmpStns$Station[tmpStns$Stn_key==myparms$mykey & tmpStns$Src==myparms$mysrc]
    } else {
      thestation=myparms$mykey
      print(paste("Station not found in stations file \'",stnsf,"\'",sep=""))
      print(paste("Setting station name to \"" ,myparms$mykey , "\" using 'myparms$Stn_key' ",sep=""), quote = FALSE)
      return(thestation)
    }
    return(thestation[1])
  } else {
    print(paste("Station file \'",stnsf, "\' not found. ",sep=""), quote = FALSE)
    print(paste("Setting station name to \"",myparms$mykey, "\" using the station key value 'myparms$mykey' ",sep=""), quote = FALSE)
    return(myparms$mykey)
  }
}

###--------------------
###-- STN_STATION: extract a station's full name from stations.csv
###--------------------

#' Get the full listening station name from the stations database using individual arguments
#'
#' Extracts a full station name from a locally stored "station.csv" database file using values for the key ('*Stn_key*') and src ('*Src*') associated with the unique station
#'
#'
#' @param mykey Short station name ('Stn_key' in stations database)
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
stn_station<-function(mykey,mysrc,myroot="",stnsf=""){
  myparms=stns_p(mykey = mykey,mysrc = mysrc,myroot = myroot,mystnsf = stnsf)
  stn_station_p(myparms)
}

###############################
#### SUBLOCS: get status of sublocation setting for a station
###############################


#---------------
#-- Sublocs: Parameterized version
#---------------

#' Get the sublocation setting for a listening station using a parameter list as the argument
#'
#' The sublocs setting indicates whether or not a listening station has detections from multiple locations.
#' \[**Note**: In a future implementation this will indicate the existence of a locations database file that
#'  will be used to sort downloaded detection data to the appropriate locations for a station.\]
#'
#' @param myparms Parameter list containing information to interact with data from a specific physical bird listening station.  See help for '[stns_p()]' for information on the contents of the parameter list.<p>
#' **Required parameters:**
#'
#'  -`mykey`: A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#'
#'  -`mysrc`: A short `character` vector of the data source type for a station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value. *Possible values are:*
#'   - **"pi"**:  A BirdNET-PI station with a data source obtained directly from the on-board SQLite database file. This will require read access to the SQLite database file.
#'   - **"bw"**:  A BirdNET-PI station with a data source downloaded using the GraphQL API code functions in this package.
#'   - **"puc"**: A PUC station with a data source downloaded using the GraphQL API functions in this package.
#' @param mssgs A `boolean` variable determining if function messages are printed to the console. The default value is TRUE.
#'
#' @returns A `boolean` variable for 'Sublocs' for the station with KEY of  `mykey` and SRC of `mysrc`
#' @export
#'
#' @examples
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p("Munn","bw",mystnsf=mystns)
#' print(stn_sublocs_p(myparms))
#' stn_sublocs_p(myparms,mssgs=TRUE)->myLocs
#' myLocs
stn_sublocs_p<-function(myparms,mssgs=TRUE){
  stn_sublocs(myparms$mykey,myparms$mysrc,myparms$mystnsf,mssgs)
}
#---------------
#-- Sublocs: Individual arguments version
#---------------

#'  Get the sublocation setting for a listening station using individual arguments
#'
#' The sublocs setting indicates whether or not a listening station has detections from multiple locations.
#' \[**Note**: In a future implementation this will indicate the existence of a locations database file that
#'  will be used to sort downloaded detection data to the appropriate locations for a station.\]
#'
#' @param mykey  A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc A short `character` vector of the data source type for a station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value. *Possible values are:*
#'- **"pi"**:  A BirdNET-PI station with a data source obtained directly from the on-board SQLite database file. This will require read access to the SQLite database file.
#' - **"bw"**:  A BirdNET-PI station with a data source downloaded using the GraphQL API code functions in this package.
#' - **"puc"**: A PUC station with a data source downloaded using the GraphQL API functions in this package.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs A `boolean` variable determining if function messages are printed to the console. The default value is TRUE.
#'
#' @returns A `boolean` variable for 'Sublocs' for the station with KEY of  `mykey` and SRC of `mysrc`
#' @export
#'
#' @examples
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' stn_sublocs("Munn","pi",mssgs=TRUE,stnsf=mystns)->myLocs
#' myLocs
#' #---
#' #-- no screen output
#' stn_sublocs("Munn","pi",stnsf=mystns)
stn_sublocs<-function(mykey,mysrc, stnsf="",mssgs=TRUE){
  stn_dfentry(mykey,mysrc,stnsf,mssgs=FALSE)->myInfo
  if(is.numeric(myInfo))return(0)
  if(mssgs){
    cat('The sublocs setting for the station "',mykey,'" with a data source of "',mysrc,'" is: ',myInfo$Sublocs,'\n',sep="")
  }
  geof=myInfo$Sublocs
}
