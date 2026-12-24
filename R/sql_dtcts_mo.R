### GOOD TO GO
###########################################################
###--- Index for functions downloading a month of SQLite data
###########################################################
# 1) SQL_DTCTS_MO_P: Extract month of detection data from a Birdnet-PI SQLite database using parameter list
# 2) SQL_DTCTS_MO: Extract month of detection data from a Birdnet-PI SQLite database using individual arguments
###########################################################

###-----------------------
###-- SQL_DTCTS_MO_P: Extract month of detection data from a Birdnet-PI SQLite database using parameter list
###-----------------------

#' Extract month of detection data from a Birdnet-PI SQLite database using parameter list
#'
#' A file dialog is presented to open an SQLite database downloaded from a Birdnet-PI station.
#' A monthly subset of observation data for the timeframe specified is extracted and returned via the parameter list.
#'
#'
#' @param myparms List of parameter values to determine station, src and timeframe of data to download.
#' @param mydbfile File path of database to load. The default value of an empty `character` vector opens a file dialogue to load database.
#' The database can also be loaded by providing a path to the file.
#' @seealso [stns_p()] for parameter list structure
#'
#' @returns Parameter list including retrieved month of Birdnet-PI detections stored as 'myparms$brdfrm'
#'
#'
#' @export
#'
#' @examples
#' ##--------------------------
#' ##-- Get a month of data
#' ## -- Note: example database is not a full month
#' ##--------------------------
#' dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
#' myparms=stns_p("Munn","pi",myyr=2024,mymo=2)
#' myparms=sql_dtcts_mo_p(myparms,mydbfile=dbFile)
#' str(myparms, max.level = 1,digits.d=7)
#'
#' ##--------------------------
#' ##-- Display two arbitrarily chosen detections
#' ##--------------------------
#' myBirds=myparms$brdfrm
#' str(myBirds[c(25,42),], max.level = 1,digits.d=7, vec.len = 2)
sql_dtcts_mo_p<-function(myparms,mydbfile=""){
   if(myparms$mymo==0 || myparms$myyr==0){
   cat('\nA value for `myparms$mymo` and `myparms$myyr` must be set in the parameter list.\n')
   cat("\n")
   return(0)
 }
  myparms$brdfrm=sql_dtcts_mo(myparms$myyr,myparms$mymo,mydbfile=mydbfile)
 myparms=myparms
}
###-----------------------
###-- SQL_DTCTS_MO: Extract month of detection data from a Birdnet-PI SQLite database using individual arguments
###-----------------------

#' Extract month of detection data from a Birdnet-PI SQLite database using individual arguments
#'
#' @param myyr A `numeric` for the year of the data requested.
#' @param mymo A `numeric` for the month of the data requested.
#' @param mydbfile File path of database to load. The default value of an empty `character` vector opens a file dialogue to load database.
#'   The database can also be loaded by providing a path to the file.
#'
#' @returns A dataframe containing the month of detections requested.
#' @export
#'
#' @examples
#' ##--------------------------
#' ##-- Get a month of data
#' ##--------------------------
#' dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
#' myBirds=sql_dtcts_mo(2024,2,dbFile)
#' str(myBirds, max.level = 3,digits.d=7, vec.len = 2)
#' ##--------------------------
#' ##-- Display two arbitrarily chosen detections
#' ##--------------------------
#' str(myBirds[c(25,42),], max.level = 1,digits.d=7, vec.len = 2)
sql_dtcts_mo<-function(myyr,mymo,mydbfile=""){
  myBirds=sql_dwn(mydbfile=mydbfile)
  ##-------
  ##--- set start and end dates accounting for different dates months end on.
  ##-------
  strtDate=paste(myyr,moStr(mymo),"01",sep="-")
  if(mymo<12){
    endDate=paste(myyr,moStr(mymo+1),"01",sep="-")
  } else {
    endDate=paste(myyr+1,"01","01",sep="-")
  }
  ##-------
  ##--- select start and end dates
  ##-------
  myBirds=myBirds[myBirds$Date>=strtDate,]
  myBirds= myBirds[myBirds$Date<endDate,]
  if(nrow(myBirds)==0){
    cat('\n No detections found for the time frame selected.\n')
    return(0)
  }
  myBirds= myBirds[order(myBirds$Date[]), ]
theBirds=myBirds
}

