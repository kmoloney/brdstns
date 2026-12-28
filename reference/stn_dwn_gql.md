# Download bird listening station information using the GraphQL API for "puc" and "bw" stations.

The download is done from the
[Birdweather.com](https://app.birdweather.com/api/index.html) database
files using GraphQL.

## Usage

``` r
stn_dwn_gql(stnid)
```

## Arguments

- stnid:

  A `numeric` with the ID number of station determined by selecting the
  station from the Birdweather.com [map](https://app.birdweather.com) or
  the birdweather app on a phone or tablet.

## Value

Dataframe with one row containing station information

## Examples

``` r
##---------------------------
##--  PUC station information downloaded from birdweather.com
##---------------------------
stn_dwn_gql(3471)->newStn
str(newStn)
#> 'data.frame':    1 obs. of  17 variables:
#>  $ type                 : chr "puc"
#>  $ id                   : chr "3471"
#>  $ coords.lat           : num 40.7
#>  $ coords.lon           : num -74.3
#>  $ timezone             : chr "America/New_York"
#>  $ earliestDetectionAt  : chr "2024-03-18T20:27:28-04:00"
#>  $ latestDetectionAt    : chr "2026-12-28T17:33:46-05:00"
#>  $ state                : chr "New Jersey"
#>  $ country              : chr "United States"
#>  $ continent            : chr "North America"
#>  $ name                 : chr "Cedar Cottage"
#>  $ hasProbabilities     : logi TRUE
#>  $ minConfidence        : num 0.5
#>  $ minProbability       : num 0.05
#>  $ portableDetections   : logi FALSE
#>  $ locationPrivacyRadius: int 1560
#>  $ locationPrivacy      : logi TRUE
##---------------------------
##-- BirdNET-Pi station downloaded from birdweather.com
##---------------------------
stn_dwn_gql(4376)->newStn
str(newStn)
#> 'data.frame':    1 obs. of  17 variables:
#>  $ type                 : chr "birdnetpi"
#>  $ id                   : chr "4376"
#>  $ coords.lat           : num -33.7
#>  $ coords.lon           : num 151
#>  $ timezone             : chr "Australia/Sydney"
#>  $ earliestDetectionAt  : chr "2024-05-18T11:51:38+10:00"
#>  $ latestDetectionAt    : chr "2026-12-29T09:50:53+11:00"
#>  $ state                : chr "New South Wales"
#>  $ country              : chr "Australia"
#>  $ continent            : chr "Oceania"
#>  $ name                 : chr "BirdNET-Pi - Faulconbridge, NSW, Australia"
#>  $ hasProbabilities     : logi TRUE
#>  $ minConfidence        : logi NA
#>  $ minProbability       : logi NA
#>  $ portableDetections   : logi FALSE
#>  $ locationPrivacyRadius: int 1560
#>  $ locationPrivacy      : logi FALSE

```
