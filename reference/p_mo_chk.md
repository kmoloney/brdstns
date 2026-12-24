# Check to determine if a value for month in a `stn_p` list is acceptable.

Parameter values for `plist$mymo` must be a whole number: {1,...,12}.

## Usage

``` r
p_mo_chk(mymo)
```

## Arguments

- mymo:

  An `integer` that selects a month of data to process. The default is
  `0` which selects all months. Several functions in the package require
  a specific month to be entered

## Value

A `boolean` indicating whether the `plist$mymo` parameter value contains
a valid month.

## Examples

``` r
##-----------------------
##-- Set an acceptable value
##-----------------------
p_mo_chk(9)->myresult


##-----------------------
##-- Set an unacceptable value
##-----------------------
p_mo_chk("1")
#> 
#> An acceptable numeric value for 'plist$mymo' is required to be in the parameter list passed to the function.
```
