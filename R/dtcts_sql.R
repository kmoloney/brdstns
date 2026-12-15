###--- Index for functions adding stations to stations database file
# 1) DTCTS_SQL_MO_P: Extract month of detection data from a Birdnet-PI SQLite database using parameter list
# 2) DTCTS_SQL_MO: Extract month of detection data from a Birdnet-PI SQLite database using individual arguments
# 3) DTCTS_SQL: Get detection data from BirdNET-PI SQLite database
###---

###-----------------------
###-- DTCTS_SQL_MO_P: Extract month of detection data from a Birdnet-PI SQLite database using parameter list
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
#' dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
#' myparms=stns_p("Munn","pi",myyr=2024,mymo=2)
#' myparms=dtcts_sql_mo_p(myparms,mydbfile=dbFile)
#' str(myparms$brdfrm)
#'
dtcts_sql_mo_p<-function(myparms,mydbfile=""){
  myparms$brdfrm=dtcts_sql_mo(myparms$myyr,myparms$mymo,mydbfile)
 myparms=myparms
}
###-----------------------
###-- DTCTS_SQL_MO: Extract month of detection data from a Birdnet-PI SQLite database using individual arguments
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
#' dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
#' myBirds=dtcts_sql_mo(2024,2,dbFile)
#' str(myBirds)
dtcts_sql_mo<-function(myyr,mymo,mydbfile=""){
  myBirds=dtcts_sql(mydbfile)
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
theBirds=myBirds
}

###-----------------------
###-- DTCTS_SQL: Get detection data from BirdNET-PI SQLite database
###-----------------------

#' Get detection data from BirdNET-PI SQLite database
#'
#' Loads detection database for a BirdNET-PI station
#'
#' @param mydbfile File name of BirdNET-PI database.  Default of "" results in an open file dialog
#'
#' @importFrom RSQLite dbConnect dbDisconnect SQLite dbReadTable dbExistsTable
#'
#' @returns Bird detection data from an SQLite database
#' @export
#'
#' @examples
#' dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
#' myDtcts=dtcts_sql(dbFile)
#' str(myDtcts)
dtcts_sql<-function(mydbfile=""){
  #----------------------------
  # 1. Set up file path to load SQLite database for station
  #----------------------------
  if(mydbfile==""){
    mydbfile=file.choose()
    # con <- dbConnect(SQLite(), file.choose() )
  }
  if(!file.exists(mydbfile)){
    print("Database file not found!")
    return(0)
  }
  #----------------------------
  # 2. Connect to the SQLite database
  #----------------------------
  con <- dbConnect(SQLite(),mydbfile)
  #----------------------------
  # 3. Read the entire table into a data frame
  #----------------------------
  if(dbExistsTable(con, "detections")){
    theDat <- dbReadTable(con, "detections")
  } else {
    cat('\nThe bird "detections" table was not found in the database.\n')
    dbDisconnect(con)
    return(0)
  }
  dbDisconnect(con)
  myBirds=theDat
}

