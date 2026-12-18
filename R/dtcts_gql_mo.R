#' Download one month of detection data from online GraphQL databases
#'
#' Downloads data from Birdweather.com databases for BirdNET-Pi and PUC stations
#'
#' @param myparms List of parameter values to determine station, src and timeframe of data to download.
#' Required parameters in list are "station name", "station source", "Year" and "Month". See 'bw_plst_set()' for more information.
#'
#' @importFrom lubridate year month
#'
#'
#'@seealso
#' -  [stns_p()]
#'
#' @return  Dataframe with retreived monthly data
#' @export
#'
#' @examples
#'
#' myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2026,mymo=11)
# #' dtcts_gql_mo(myparms)->myTest
#'
dtcts_gql_mo<-function(myparms){
  ##------------------
  ##--- setup parameters for download
  ##------------------
  myIDs=c(stn_id_p(myparms,mssgs=FALSE))
  q_vars=dtcts_qvars_mo(myparms$myyr,myparms$mymo,myIDs)
  ##------------------
  ##--- download data and put into dataframe format for download data
  ##------------------
  print("Downloading data from Birdweather...")
  dwn_gql(myQ=dtcts_q,myvars=q_vars) -> myBirds
  myBirds<- dtcts_dfset_gql(myBirds)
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

