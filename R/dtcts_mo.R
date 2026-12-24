### GOOD TO GO

########################################
###--- Index for functions downloading detections using GraphQL
# 1) DTCTS_ALL_MO: Download a month of listening station data
########################################

###-----------------------
###-- DTCTS_ALL_MO: Download a month of listening station data
###---------------

#' Download a month of listening station data
#'
#' Calls functions to query a PUC or BirdNET-Pi database for one month of data.
#' BirdNET-PI can be sourced either directly from an SQLite database (`src` = *"pi"*) or from birdweather.com (`src` = *"bw"*).
#' PUC data is obtained from birdweather.com (`src` = "puc"). <br><br>
#' When `src` = *"pi"*, `mydbfile` can be used to specify a name and path of a BirdNET-PI SQLite database to load. The default value for `mydbfile` of an empty string "" results in an 'open.file()' dialogue.
#'
# #' @param myparms Parameter list for selecting station, data src, year and month for download
#' @inheritParams sql_dwn
#' @inheritParams stns_add_p
#' @returns Parameter list with downloaded data attached to '*`myparms$brdfrm`*'
#'
#' @details
#' - **Additional required parameters for** '*myparms*' (see [stns_p()])**:**
#'    - **myyr** - A `numeric` that selects a year of data to processs. Must be a whole number between 1999 and `r format(Sys.Date(), "%Y")`.
#'    - **mymo** - A `numeric` that selects a month of data to process. Must be a whole number between 1 and 12.
#'
#'
#' @seealso
#' - [stns_p()] - A `function` creating a parameter list structure that is used as the argument for *'myparms'*.
#' - [sql_dtcts_mo_p()] -  A `function` for downloading a month of data from native BirdNET-Pi databases; called by this function when `myparms$mysrc`="pi".
#' - [gql_dtcts_mo()] - A `function` for downloading a month of data from [Birdweather.com](https://birdweather.com) databases; called by this function when `myparms$mysrc`="bw" or "puc".
#' @export
#'
#' @examples
#' ##------------------------------------
#' ##-- Example retrieving data from an internal SQLite database
#' ##--    for a "pi" bird listening station.
#' ##------------------------------------
#' stnf=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p(mykey = "Munn", mysrc ="pi",myyr=2025,mymo=12,mystnsf=stnf)
#' mydbf=system.file("extdata/Munn_2025_sub.db", package = "brdstns")
#' dtcts_mo(myparms,mydbfile=mydbf)->myDtctsOut
#' str(myDtctsOut, max.level = 1,digits.d=7, vec.len = 2)
#' str(myDtctsOut$brdfrm[c(38,56),],digits.d=7, vec.len = 2)
#'\dontrun{
#' ##------------------------------------
#' ##-- Example Not Run
#' ##------------------------------------
#' ##-- The example code below can be copy/pasted into the console and run.
#' ##-- It will download data from birdweather.com using the
#' ##-- GrapQL API.  This takes some time as it is a full month of data.
#' ##------------------------------------
#
#' stnf=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2025,mymo=12,mystnsf=stnf)
#' dtcts_mo(myparms)->myDtctsOut
#' str(myDtctsOut$brdfrm[1,])}
#'

dtcts_mo<-function(myparms,mydbfile=""){
 if(myparms$mymo==0 || myparms$myyr==0){
   cat('\nA value for `myparms$mymo` and `myparms$myyr` must be set in the parameter list.\n')
   cat("\n")
   return(0)
 }
   if(myparms$mysrc=="pi"){
    sql_dtcts_mo_p(myparms,mydbfile=mydbfile) ->myparms
  }
  if(myparms$mysrc=="bw" || myparms$mysrc=="puc") {
    gql_dtcts_mo(myparms) ->myparms
  }
  invisible(myparms)
}


