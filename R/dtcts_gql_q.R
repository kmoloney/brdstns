dtcts_gql_q<-'query Detections($stationIds: [ID!], $startd: ISO8601Date, $endd: ISO8601Date,$cafter: String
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
