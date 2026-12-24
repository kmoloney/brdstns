# Create folder path for data file storage

Produces a relative path name under the working directory based on root
path ("myroot"), station name ("stn"), station type ("sfx"), and
subfolder ("sbfldr"), i.e., "myroot/stn/stn-sfx/sbfldr"

## Usage

``` r
stn_fldr_bld(myroot = "Aviary", stn = "", sfx = "", sbfldr = "")
```

## Arguments

- myroot:

  Starting directory for path holding data for the project with the root
  being the working directory

- stn:

  Bird detection station name

- sfx:

  The suffix represents the source of the station data data:

  - \*"pi": \* BirdNET-Pi data obtained directly from its SQLite
    database

  - \*"bw": \* BirdNET-Pi data obtained by download from Birdweather.com

  - \*"puc": \* PUC data obtained by download from Birdweather.com

- sbfldr:

  Subfolder for holding data, e.g., "downloads", "archives", etc.

## Value

Path to a data folder

## Examples

``` r
stn_fldr_bld(myroot="myroot",stn="stn",sfx="sfx",sbfldr="sbfldr")
#> [1] "myroot/stn/stn-sfx/sbfldr"
stn_fldr_bld(stn = "Munn",sbfldr = "archives", sfx = "bw")
#> [1] "Aviary/Munn/Munn-bw/archives"
stn_fldr_bld(stn = "Munn",sbfldr = "archives")
#> [1] "Aviary/Munn/archives"
stn_fldr_bld(stn = "Munn")
#> [1] "Aviary/Munn"
stn_fldr_bld()
#> [1] "Aviary"
```
