## Cleared second pass seems like should be ready

###--- Index for stations utility files
# 1) STNS_DFDUMMY: Creates a dummy dataframe
# 2) MoSTR:   Converts a month represented by an integer to a month as a two character string
# 3) STNS_FP: Returns path to stations.csv
# 4) STNS_ISO_DATE: Determines if a date character vector is in proper ISO 8601 format and is a legitimate date
# 5) STNS_SV: Save an updated "stations.csv" file
# 6) STNS_SV_REP: Report changes in column data values to be saved
###---

###-----------------------
###-- STNS_DFDUMMY: Creates a dummy dataframe
###-----------------------

#' Creates a dummy dataframe
#'
#' Used for initial setup of stations.csv file
#' Not exported
#' @returns dummy database
#' @noRd
stns_dfdummy<-function(){
  newstation<- data.frame(
    Stn_key = NA,
    Station = NA,
    Src=NA,
    id= NA,
    Lat= NA,
    Lon= NA,
    GeoF=NA,
    Sublocs=NA,
    TZone=NA,
    dtFirst=NA,
    dtLast=NA,
    state= NA,
    country=NA,
    continent=NA,
    Bw_name=NA
  )
}
###-----------------------
###-- MoSTR: Converts a month represented by an integer to a month as a two character string
###-----------------------

#-- returns string representing month for file name construction
#' bw_moStr converts an integer into a string of two digits representing a month
#'
#'
#' @param num_mo Integer between 1 and 12 representing a month
#'
#' @return Two character string representing a month
#' @noRd
#' @examples
#' moStr(3)
moStr <- function(num_mo){
  if(num_mo > 12 || num_mo < 1 || num_mo%%1 != 0){
    message("number must be an acceptable integer representing month")
    return(0)
  }
  mo =  c("01","02","03","04","05","06","07","08","09","10","11","12")
  return (mo[num_mo])
}



###-----------------------
###-- STNS_FP: Returns path to stations.csv
###-----------------------

#' Set path and filename to stations database file
#'
#' Sets and returns the path to the stations database file.  The default path is *'Aviary/brddat/stations.csv'*.
#'
#' @param stnsf User chosen path to stations database file. The default file path is *"Aviary/brddat/staions.csv"*. See 'stns_p()' for more information
#' @param root User chosen root for the stations database file.  It produces the path path *'**root**/brddat/staions.csv'*
#'
#' @returns Path to stations database file.
#' @export
#'
#' @seealso [stns_p()]
#'
#' @examples
#' stns_fp()
#' stns_fp(root="data")
#' stns_fp(stnsf="newdata/brddat/stations.csv")
stns_fp<-function(stnsf="",root=""){
  if(stnsf==""){
   if(root=="") stnsf=paste(stnsroot,"brddat/stations.csv",sep="/")
   if(root!="")stnsf=paste(root,"brddat/stations.csv",sep="/")
  }
  return(stnsf)
}

###--------------------
###-- STNS_ISO_DATE: Determines if a date character vector is in proper ISO 8601 format and is a legitimate date
###--------------------

#' Check if character vector is in proper date format
#'
#' The character vector is checked to determine if it is in ISO 8601 date format and is an acceptable date
#'
#' @param x A `charcter` vector
#' @param mssgs A `boolean` to deterimine if an error message is printed to the console. TRUE prints and FALSE does not.
#'
#' @returns A `boolean` which is `FALSE` if date is incorrect due to string format or allowable date.
#' @export
#'
#' @examples
#' stns_iso_date("2026-12-12")
#' stns_iso_date("2026-12-41")
#' stns_iso_date("26-12-12")
stns_iso_date <- function(x,mssgs=TRUE) {
  myStatus=grepl("^\\d{4}-\\d{2}-\\d{2}$", x) & !is.na(as.Date(x, format = "%Y-%m-%d", optional = TRUE))
  if(!myStatus & mssgs){
    print("Date is not a proper ISO 8601 date")
  }
  myStatus=myStatus
}

###--------------------
###-- STNS_SV: Save an updated "stations.csv" file
###--------------------

#' Save updated "stations.csv" file
#'
#' @param mystns A `data.frame` containing an updated copy of the `stations.csv` database file.
#' @param mychoice An `integer` used to set an *a priori* response to the function's YES/NO menu regarding whether the current station's Lat/Lon values should be overwritten on disk.
#'  A value of `0` will trigger the console menu. A value of `1` will give the response of YES to the menu dialogue and will save the updated Lat/Lon values to the listening stations' database file "stations.csv". Any other value will prevent the original "stations.csv" file from being overwritten.
#' @param mssg A `character` vector containing a message indicating an update "XX" was not saved.
#' @param stnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#'
#' @returns Only a notification to the console if a file was not saved.
#'
#' @noRd
stns_sv<-function(mystns,mychoice,mssg="Updated XX not saved",stnsf=""){
  if(stnsf=="")stnsf=stns_fp()
  if (!mychoice) {
    choice <-  menu(c("Yes", "No"), title = paste("Overwrite stations.csv with new coords?"))
  } else {
    choice<- 1L # Default choice for non-interactive mode
  }
  if(mychoice)choice=mychoice
  if(choice==1){
    backup<-paste0(file_path_sans_ext(stnsf), "_backup.", file_ext(stnsf))
    cat('Original "stations.csv" file saved as "stations_backup.csv"')
    file.copy(from = stnsf, to = backup, overwrite = TRUE)
    write.csv(mystns,stnsf, row.names = FALSE)
  }
  if(choice!=1){
    print(mssg)
    return(0)
  }
}

###--------------------
###-- STNS_SV_REP: Report changes in column data values to be saved
###--------------------

#' Report changes in data column values
#'
#' @param orig A 'dataframe' with the original data values.
#' @param new A 'dataframe' with the new data values.
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc A `character` vector providing a station type for data, i.e., "puc", "bw" or "pi". Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value.
#' @param mycolmn A `character` vector with the name of the data column(s) being changed.
#'
#' @returns Report
#' @keywords internal
#' @noRd
# #' @export
# #' @examples
# #' orig <- data.frame(Lat =42.0253,Lon = -93.6747)
# #' new <- data.frame(Lat =43.9999,Lon = -93.8000)
# #' stns_sv_rep(orig,new,"Munn","pi","Coordinates")
# #'
stns_sv_rep<-function(orig,new,mykey,mysrc,mycolmn=""){

  myrep=rbind(orig,new)
  myhdr=data.frame(Status=c("Before","After"))
  myrep=cbind(myhdr,myrep)
    cat('\nUpdated ',mycolmn, ' for "',mykey,'" with a data source of "',mysrc,'"', sep="")
    print(kable(myrep, format = "simple"))
    cat("\n")
    flush.console()
myrep=myrep
}
