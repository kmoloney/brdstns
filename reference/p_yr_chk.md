# Check to determine if the parameter value for year in a `stn_p` parmeter list is acceptable.

Parameter values for `plist$myyr` must a whole number:
{1999,...,\<*current year*\>}. A `character` vector representing a year
is not acceptable.

## Usage

``` r
p_yr_chk(myyr)
```

## Arguments

- myyr:

  An `integer` that selects a year of data to processs. The default is
  `0` which selects all years. Several functions in the package require
  a specific year to be entered.

## Value

A `boolean` indicating whether the `plist$myyr` parameter value contains
a valid month.

## Examples

``` r
##-----------------------
##-- Set an acceptable value
##-----------------------
p_yr_chk(2026)->myresult

##-----------------------
##-- Set an unacceptable value
##-----------------------
p_yr_chk("1998")
#> 
#> An acceptable numeric value for 'plist$myyr' is required to be in the parameter list passed to the function.
```
