
###--- Index for functions using GraphQL to download data.
# 1) GQL_DWN: Performs a GraphQL query on the birdweather.com databases
# 2) GQL_TM_CRRCT: Corrects time in downloaded Birdweather data.
###---

###-----------------------
###-- GQL_DWN: Performs a GraphQL query on the birdweather.com databases
###-----------------------

#' Performs a general GraphQL query on the birdweather.com databases
#'
#' Detections are downloaded over a series of dates determined by the 'vars' passed as an argument
#'
#' @param myQ A `character` vector containing the GraphQL query to fill
#' @param myvars Variables for extracting detections from the online birdweather.com databases.
#' Can be set via the 'bw_grphql_qvars_set()' function. Values for "start date", "end date" and "station id" are expected.
#' Station ID is specific to the listening device as registered in the birdweather.com database.
#'
#' @importFrom ghql GraphqlClient Query
#' @importFrom jsonlite fromJSON
#' @importFrom tibble as_tibble
#' @returns dataframe of downlaoded data
#' @noRd
#' @seealso
#' - [stn_id()] - for more info on station ids
# #' @export
#'
# #' @examples
# #' stnf=system.file("extdata/stations.csv", package = "brdstns")
# #' myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2025,mymo=11,mystnsf=stnf)
# #'myIDs=c(stn_id_p(myparms,mssgs=FALSE))
# #'q_vars=dtcts_qvars_mo(myparms$myyr,myparms$mymo,myIDs)
# #' if (interactive()) {
# #'gql_dwn(myQ=.dtcts_q,myvars=q_vars)->myDtctsOut
# #' }
gql_dwn<-function(myQ,myvars){
  ###----
  ###---- Intiate connection
  ###----
  link <- 'https://app.birdweather.com/graphql'
  mycon <- GraphqlClient$new(url = link)
  q_vars=myvars
  theQ=myQ
  ###----
  ###--- Grab first page of data and setup to grab following pages
  ###----
  myQ <- Query$new()$query('link', myQ)
  result <- mycon$exec(myQ$link, variables =q_vars) |> #%>%
    fromJSON(flatten = F)
  result$data$detections$nodes  |> #%>%
    as_tibble() ->testT
  ###----Get ready for loop to read all pages for date range
  nwPage=result$data$detection$pageInfo$hasNextPage
  pgnm=1
  ###----
  ###---- Loop through pages
  while(isTRUE(nwPage)){
    q_vars$cafter=result$data$detection$pageInfo$endCursor
    result <- mycon$exec(myQ$link, variables = q_vars) |> #%>%
      fromJSON(flatten = F)
    result$data$detections$nodes  |> #%>%
      as_tibble() ->answersI
    testT=
      rbind(testT,answersI[1:nrow(answersI),])
    nwPage=result$data$detection$pageInfo$hasNextPage
    if((pgnm %% 10)==0)    print(paste("Page:", pgnm))
    pgnm=pgnm+1
  }
  ###----End loop
 print(paste("Page:", pgnm))
  cat(paste0('\n Downloaded ',nrow(testT),' detections. \n'))
  return(testT)
}

###-----------------------
###-- GQL_TM_CRRCT: Corrects time in downloaded Birdweather data.
###--  This is critical for data originating from a BirdNET-PI station
###-----------------------



#' Corrects time in downloaded Birdweather data
#'
#' Correction is required to adjust for local time of detections vs UTC time reported.
#' This is critical for data originating from a BirdNET-PI station
#'
#' @param dtfrm Data frame containing downloaded Birdweather data
#'
#' @importFrom lutz tz_lookup_coords
#' @importFrom lubridate with_tz ymd_hms
#'
#'
#' @returns Data frame of raw download with corrected time stamp
#'
#'@noRd
gql_tm_crrct<-function(dtfrm)
{
  #  dtfrm = testData
  TZone = tz_lookup_coords(dtfrm$Latitude, dtfrm$Longitude,
                           method = "accurate")
  Time_utc=ymd_hms(dtfrm$Timestamp)
  Time_lcl<-rep(NA,nrow(dtfrm))
  for(i in 1:nrow(dtfrm)){
    x=format(Time_utc[i] ,format = "%Y-%m-%dT%H:%M:%S%z")
    y=with_tz(ymd_hms(x),tzone =TZone[i])
    #    z=format(y ,format = "%Y-%m-%dT%H:%M:%S%z")
    Time_lcl[i]=format(y ,format = "%Y-%m-%dT%H:%M:%S%z")
  }
  dtfrm$Timestamp_orig=dtfrm$Timestamp
  dtfrm$Timestamp=Time_lcl
  return(dtfrm)
}

