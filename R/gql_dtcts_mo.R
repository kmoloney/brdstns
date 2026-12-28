### GOOD TO GO
########################################
###--- Index for functions downloading detections using GraphQL
# 1) GQL_DTCTS_MO: Download one month of detection data from online GraphQL databases
# 2) DTCTS_QVARS_MO: Sets variables for GraphQL query downloading a month of detection data
########################################

###-----------------------
###-- GQL_DTCTS_MO: Download one month of detection data from online GraphQL databases
###---------------


#' Download one month of detection data from online GraphQL databases
#'
#' Downloads data for bird listening stations from Birdweather.com databases for BirdNET-Pi and PUC stations.
#'
#' @inheritParams stns_add_p
#'
#' @importFrom lubridate year month
#'
#' @details
#' - **Additional required parameters for** '*myparms*' (see [stns_p()])**:**
#'    - **myyr** - An `numeric` that selects a year of data to processs. Must be a whole number between 1999 and `r format(Sys.Date(), "%Y")`.
#'    - **mymo** - An `numeric` that selects a month of data to process. Must be a whole number between 1 and 12.
#'
#'<div style="background-color: #f2f2f2; padding:30px 16px; border-radius: 4px; margin: 1em 0; ">
#' * <span style="font-weight: bold;">Note:</span>
#'  For this function <span style="font-style: italic;">'mysrc'</span> connot be = "pi".
#' </div>

#'@seealso
#' -  [stns_p()]
#'
#' @return  Dataframe with retreived monthly data
#' @export
#'
#' @examples
#' ##------------------------------------
#' ##-- Example setting up parameters to obtain data
#' ##--    for a "bw" bird listening station.
#' ##------------------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2026,mymo=11,mystnsf=mystns)
#' str(myparms)
#'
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
#' gql_dtcts_mo(myparms)->myDtctsOut
#' str(myDtctsOut$brdfrm[1,])
#' }
#'


gql_dtcts_mo<-function(myparms){
  ##------------------
  ##--- check parameter list for month and year
  ##------------------
  if(myparms$mymo==0 || myparms$myyr==0){
    cat('\nA value for `myparms$mymo` and `myparms$myyr` must be set in the parameter list.\n')
    cat("\n")
    return(0)
  }
  ##------------------
  ##--- setup parameters for download
  ##------------------
  myIDs=c(stn_id_p(myparms,mssgs=FALSE))
  q_vars=dtcts_qvars_mo(myparms$myyr,myparms$mymo,myIDs)
  ##------------------
  ##--- download data and put into dataframe format for download data
  ##------------------
  print("Downloading data from Birdweather...")
  gql_dwn(myQ=.dtcts_q,myvars=q_vars) -> myBirds
  myBirds<- .dtcts_gql_dfset(myBirds)
  ##------------------
  ##--- correct timestamps
  ##------------------
  print("Correcting Birdweather timestamps...")
  myBirds= gql_tm_crrct(myBirds)
  ##------------------
  ##--- sort order descending on TimeStamp
  ##------------------
  myBirds <- myBirds[order(myBirds$Timestamp),]
  ##------------------
  ##--- trim data to year and month
  ##------------------
  myBirds <- myBirds[(year(myBirds$Timestamp) == myparms$myyr),]
  myBirds <- myBirds[(month(myBirds$Timestamp) == myparms$mymo),]
  ##------------------
  ##--- attach to parameter list and return result
  ##------------------
  myparms$brdfrm=myBirds
  invisible(myparms)
}


###-----------------------
###-- DTCTS_QVARS_MO: Sets variables for GraphQL query downloading a month of detection data
###---------------


###-- Set variables to return month of data
###----
#' Set variables for call to GraphQL
#'
#'  Wrapper for general GraphQL download function 'bw_grphql_qvars_set()' to select for one month of data.
#'  Month is padded by one day on either side to allow for time corrections adjusting for timezone differences in timestamps
#'
#' @param yr Year of data to obtain
#' @param mo  Month of data to obtain
#' @param stns Station(s) id for obtiining data
#' @importFrom lubridate date
#' @returns Variable list for making query
# #' @export
#' @noRd
# #' @examples
# #' dtcts_qvars_mo(2026,11,c(1))
dtcts_qvars_mo<-function(yr,mo,stns){
  first_d=paste(yr,moStr(mo),"01",sep="-")
  #  last_d=paste(yr,moStr(mo+1),"01",sep="-")
  if(mo==12){
    last_d= date(paste(yr,moStr(mo),"31",sep="-"))+1
  } else {
    last_d=paste(yr,moStr(mo+1),"01",sep="-")
  }
  first_d=as.character(date(first_d)-1)
  return(.dtcts_qvars(first_d,last_d,stns))
}

