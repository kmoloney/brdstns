## GOOD TO GO

###--- Index for functions downloading detections using GraphQL
# 1) DTCTS_GQL_DFSET: Sets dataframe column names for GraphQL downloads
# 2) DTCTS_Q: GraphQL query structure for downloading detection data
# 3) DTCTS_QVARS: Sets variables for GraphQL query downloading detection data
###---

###-----------------------
###-- DTCTS_GQL_DFSET: Sets dataframe column names for GraphQL downloads
###-----------------------

###----
#' Sets dataframe column names for GraphQL downloads
#'
#' @param testT Data frome to adjust to correct column headrs and timestamp format for brdbrain data
#'
#' @returns Corrected dataframe
#  @export
#' @noRd
.dtcts_gql_dfset<-function(testT){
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

.dtcts_q<-'query Detections($stationIds: [ID!], $startd: ISO8601Date, $endd: ISO8601Date,$cafter: String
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
#'
#' @returns  List of variables to feed to query
# #' @export
#'
#' @noRd
.dtcts_qvars<-function(start,end,stns){
  newVar<- list(
    startd=start,
    endd=end,
    stationIds =stns,
    cafter=""
  )
  return(newVar)
}



