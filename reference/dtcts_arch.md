# Saves a month of raw bird song data to archive folders

Downloaded data attached to the 'myparms' list argument is saved in
subfolders to the listening station folder as ".csv" and ".rsd" files.

- The CSV file is saved in an "archives-csv" subfolder.

- The RSD file is saved in an "archives" subfolder

## Usage

``` r
dtcts_arch(myparms, svCSV = TRUE, svRDS = TRUE)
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

- svCSV:

  A `boolean`, when TRUE the function will save a ".csv" file of the
  downloaded data.

- svRDS:

  A `boolean`, when TRUE the function will save an ".rds" file of the
  downloaded data.

## Value

Parameter list as pass through

## Details

- **Optional parameters for '`myparms`'** (see
  [`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md))**:**

  - `myyr` - An `integer` that selects a year of data to processs. It is
    used in construcing the file name for the saved file. Can be used
    even if `mymo`=0

  - `mymo` - An `integer` that selects a month of data to process. It is
    used in construcing the file name for the saved file and requires a
    valid value for `myyr`.

## See also

[`stns_p()`](https://kmoloney.github.io/brdstns/reference/stns_p.md)
