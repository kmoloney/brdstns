# Performs a GraphQL query on the birdweather.com databases

Detections are downloaded over a series of dates determined by the
'vars' passed as an argument

## Usage

``` r
gql_dwn(myQ, myvars)
```

## Arguments

- myQ:

  A `character` vector containing the GraphQL query to fill

- myvars:

  Variables for extracting detections from the online birdweather.com
  databases. Can be set via the 'bw_grphql_qvars_set()' function. Values
  for "start date", "end date" and "station id" are expected. Station ID
  is specific to the listening device as registered in the
  birdweather.com database.

## Value

dataframe of downlaoded data

## See also

- [`stn_id()`](https://kmoloney.github.io/brdstns/reference/stn_id.md) -
  for more info on station ids

## Examples

``` r
stnf=system.file("extdata/stations.csv", package = "brdstns")
myparms=stns_p(mykey = "Munn", mysrc ="bw",myyr=2025,mymo=11,mystnsf=stnf)
myIDs=c(stn_id_p(myparms,mssgs=FALSE))
q_vars=dtcts_qvars_mo(myparms$myyr,myparms$mymo,myIDs)
if (interactive()) {
gql_dwn(myQ=.dtcts_q,myvars=q_vars)->myDtctsOut
}
```
