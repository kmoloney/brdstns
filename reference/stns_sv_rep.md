# Report changes in data column values

Report changes in data column values

## Usage

``` r
stns_sv_rep(orig, new, mykey, mysrc, mycolmn = "")
```

## Arguments

- orig:

  A 'dataframe' with the original data values.

- new:

  A 'dataframe' with the new data values.

- mykey:

  A `character` vector providing a short name for a specific physical
  bird listening station. Used as a KEY value for the '*stations.csv*'
  database file in conjunction with the '*mysrc*' value.

- mysrc:

  A `character` vector providing a station type for data, i.e., "puc",
  "bw" or "pi". Used as a KEY value for the '*stations.csv*' database
  file in conjunction with the '*mykey*' value.

- mycolmn:

  A `character` vector with the name of the data column(s) being
  changed.

## Value

Report

## Examples

``` r
orig <- data.frame(Lat =42.0253,Lon = -93.6747)
new <- data.frame(Lat =43.9999,Lon = -93.8000)
stns_sv_rep(orig,new,"Munn","pi","Coordinates")
#> 
#> Updated Coordinates for "Munn" with a data source of "pi"
#> 
#> Status        Lat        Lon
#> -------  --------  ---------
#> Before    42.0253   -93.6747
#> After     43.9999   -93.8000
#> 
```
