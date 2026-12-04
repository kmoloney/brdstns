

#' Get row number of station
#'
#' Retrieves the row of a station's from the stations data base file
#'
#'
#' @param mykey STuff
#' @param mysrc Stuff
#' @param dbf Stuff
#'
#' @returns Stuff
#' @export
#'
#' @examples
stn_row<-function(mykey,mysrc, dbf){
which(dbf$Stn_key == mykey & dbf$Src==mysrc)
  }
