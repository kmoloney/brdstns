## Cleared second pass seems like should be ready

###--- Index for stations utility files
# 1) SET DUMMY DATAFRAME
# 2) CHANGE MONTH AS INTEGER TO A TWO-CHARACTER STRING
# 3) GET STATIONS DATAFRAME PATH
###---

###-----------------------
###-- Stns_dfdummy: Creates a dummy dataframe
###-----------------------

#' Creates a dummy dataframe
#'
#' Used for initial setup of stations.csv file
#' Not exported
#' @returns dummy database
#' @noRd
#'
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
###-- MoStr: Converts a month represented by an integer to a month as a two character string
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
###-- Stns_fp: Returns path to stations.csv
###-----------------------

#' Path to stations database file
#'
#' Sets and returns the path to the stations database file.  The default path is *'Aviary/brddat/staions.csv'*.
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


