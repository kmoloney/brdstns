# Save one month of data

Save one month of data

## Usage

``` r
dtcts_mo_sv(myparms, mydbfile = "")
```

## Arguments

- myparms:

  A `list` containing parameters for functions accessing data for
  physical bird listening stations. See help for
  '[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)'
  for information on the contents of the parameter list. Two key value
  parameters that are always required are listed below. For some
  functions additional parameters are required and will be listed in the
  details section.

  - **`mykey`**: A `character` vector providing a short name for a
    specific physical bird listening station. Used as a KEY value for
    the '*stations.csv*' database file in conjunction with the '*mysrc*'
    value.

  - **`mysrc`**: A short `character` vector of the data source type for
    a station. Used as a KEY value for the '*stations.csv*' database
    file in conjunction with the '*mykey*' value. *Possible values are:*

    - *"pi"*: A BirdNET-PI station with a data source obtained directly
      from the on-board SQLite database file. This will require read
      access to the SQLite database file.

    - *"bw"*: A BirdNET-PI station with a data source downloaded using
      the GraphQL API code functions in this package.

    - *"puc"*: A PUC station with a data source downloaded using the
      GraphQL API functions in this package.

- mydbfile:

  File name and path of a BirdNET-PI SQLite database. The default value
  of an empty string `""` results in an '`open.file()`' dialogue.

## Value

myparms with downloaded data attached

## Examples

``` r
x =3
y=12
```
