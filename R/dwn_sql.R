
###-----------------------
###-- DWN_SQL: Get detection data from BirdNET-PI SQLite database
###-----------------------

#' Get detection data from BirdNET-PI SQLite database
#'
#' Loads detection database for a BirdNET-PI station
#'
#' @param mydbfile File name and path of a BirdNET-PI SQLite database.  The default value of an empty string `""` results in an '`open.file()`' dialogue.
#'
#' @importFrom RSQLite dbConnect dbDisconnect SQLite dbReadTable dbExistsTable
#'
#' @returns Bird detection data from an SQLite database
#' @export
#'
#' @examples
#' dbFile=system.file("extdata/Munn-example.db", package = "brdstns")
#' myDtcts=dwn_sql(dbFile)
#' str(myDtcts)
dwn_sql<-function(mydbfile=""){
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
