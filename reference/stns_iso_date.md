# Check if character vector is in proper date format

The character vector is checked to determine if it is in ISO 8601 date
format and is an acceptable date

## Usage

``` r
stns_iso_date(x, mssgs = TRUE)
```

## Arguments

- x:

  A `charcter` vector

- mssgs:

  A `boolean` to deterimine if an error message is printed to the
  console. TRUE prints and FALSE does not.

## Value

A `boolean` which is `FALSE` if date is incorrect due to string format
or allowable date.

## Examples

``` r
stns_iso_date("2026-12-12")
stns_iso_date("2026-12-41")
#> [1] "Date is not a proper ISO 8601 date"
stns_iso_date("26-12-12")
#> [1] "Date is not a proper ISO 8601 date"
```
