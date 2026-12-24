# Create a filename with included path

Create a filename for opening or saving a bird detection station data
file

## Usage

``` r
stn_fnm_bld(pth = "", hdr = "", stn = "", sfx = "", extn = ".csv")
```

## Arguments

- pth:

  Path to file

- hdr:

  Prefix to add to file name

- stn:

  Name of detection station

- sfx:

  Suffix to add to file name

- extn:

  File extension type, e.g., ".txt" or ".csv"

## Value

File Name including path

## Examples

``` r
stn_fnm_bld(pth="pth",stn="stn", sfx = "sfx",hdr = "hdr",extn=".ext")
#> [1] "pth/hdr-stn-sfx.ext"
stn_fnm_bld("data/Munn/Munn-pi/archives","Munn", sfx = "pi",hdr = "2024-05-12-detections")
#> [1] "data/Munn/Munn-pi/archives/2024-05-12-detections-Munn-pi.csv"
stn_fnm_bld(stn = "Munn", sfx = "pi",hdr = "2024-05-12-detections")
#> [1] "2024-05-12-detections-Munn-pi.csv"
```
