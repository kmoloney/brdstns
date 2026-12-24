# Set variables for call to GraphQL

Wrapper for general GraphQL download function 'bw_grphql_qvars_set()' to
select for one month of data. Month is padded by one day on either side
to allow for time corrections adjusting for timezone differences in
timestamps

## Usage

``` r
dtcts_qvars_mo(yr, mo, stns)
```

## Arguments

- yr:

  Year of data to obtain

- mo:

  Month of data to obtain

- stns:

  Station(s) id for obtiining data

## Value

Variable list for making query

## Examples

``` r
dtcts_qvars_mo(2026,11,c(1))
#> $startd
#> [1] "2026-10-31"
#> 
#> $endd
#> [1] "2026-12-01"
#> 
#> $stationIds
#> [1] 1
#> 
#> $cafter
#> [1] ""
#> 
```
