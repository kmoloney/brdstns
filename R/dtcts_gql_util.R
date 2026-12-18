
###--- Index for functions downloading detections using GraphQL
# 1) DTCTS_DFSET_GQL: Sets dataframe column names for GraphQL downloads
# 2) DTCTS_Q: GraphQL query structure for downloading detection data
# 3) DTCTS_QVARS: Sets variables for GraphQL query downloading detection data
# 4) DTCTS_QVARS_MO: Sets variables for GraphQL query downloading a month of detection data
###---

###-----------------------
###-- DTCTS_Q: GraphQL query structure for downloading detection data
###-----------------------

###----
#' Sets dataframe column names for GraphQL downloads
#'
#' @param testT Data frome to adjust to correct column headrs and timestamp format for brdbrain data
#'
#' @returns Corrected dataframe
# #' @export
#' @noRd
dtcts_dfset_gql<-function(testT){
  myBirds <- data.frame(
    Timestamp=testT$timestamp,
    Common.Name=testT$species$commonName,
    Scientific.Name=testT$species$scientificName,
    Latitude=testT$coords$lat,
    Longitude=testT$coords$lon,
    Station=testT$station$name,
    Station.id=testT$station$id,
    Score=testT$score,
    Confidence=testT$confidence,
    Probability=testT$probability,
    Mode=testT$mode
  )
  return(myBirds)
}


###-----------------------
###-- DTCTS_Q: GraphQL query structure for downloading detection data
###-----------------------

dtcts_q<-'query Detections($stationIds: [ID!], $startd: ISO8601Date, $endd: ISO8601Date,$cafter: String
) {
   detections(
     stationIds: $stationIds
     period: { from: $startd, to: $endd, timezone: "UTC" }
     after: $cafter
      classifications: "avian"
   ) {
     speciesCount
     totalCount
     nodes {
      timestamp
      species {
         commonName
         scientificName
         }
       coords {
         lat
         lon
         }
       station {
         id
         name
         }
       score
       confidence
       probability
       mode
     }
     pageInfo {
       endCursor
       hasNextPage
     }
   }
 }
'


###-----------------------
###-- DTCTS_QVARS: Sets variables for GraphQL query downloading detection data
###---------------

###- Set query variables
###----
#' Set variables for downloading detection data using GraphQL
#'
#' List is used as argument for 'stn_gql_dwn()' to download detection data from Birdweather.com [map](https://app.birdweather.com)
#'
#' @param start String of start date for extracting data
#' @param end  String for ending date for extracting data
#' @param stns Station ID numbers on Birdweather
#'
#' @seealso
# #' - [bw_grphql_dtcts_dwn()]
#'
#' @returns  List of variables to feed to query
# #' @export
#'
#' @noRd
dtcts_qvars<-function(start,end,stns){
  newVar<- list(
    startd=start,
    endd=end,
    stationIds =stns,
    cafter=""
  )
  return(newVar)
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
#' @seealso
# #' - [dtcts_qvars()]
# #' - [bw_grphql_tm_crrct()]
#' @noRd
#' @returns Variable list for making query
#'
#' @examples
dtcts_qvars_mo<-function(yr,mo,stns){
  first_d=paste(yr,moStr(mo),"01",sep="-")
  #  last_d=paste(yr,moStr(mo+1),"01",sep="-")
  if(mo==12){
    last_d= date(paste(yr,moStr(mo),"31",sep="-"))+1
  } else {
    last_d=paste(yr,moStr(mo+1),"01",sep="-")
  }
  first_d=as.character(date(first_d)-1)
  return(dtcts_qvars(first_d,last_d,stns))
}


