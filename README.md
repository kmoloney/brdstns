
<!-- README.md is generated from README.Rmd. Please edit that file -->

# brdstns <a href="https://kmoloney.github.io/brdstns/"><img src="man/figures/logo.jpg" alt="brdstns website" style="border: 4px solid #333; margin: 0 1.25rem 1rem 0;" align="right" height="80"/></a>

<!-- badges: start -->

[![R-CMD-check](https://github.com/kmoloney/brdstns/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/kmoloney/brdstns/actions/workflows/R-CMD-check.yaml)

<!-- badges: end -->

## Package overview

  There are a number of publicly available data sources for bird
listening stations. The focus of this R-package is to leverage data from
stations that listen continuously, analyze songs to indentify species,
and have readily availalbe data for exploring bird detections as
determined by bird calls heard over time. This includes not only data
downloadable from the web through API’s, but also data that can be
obtained from at-home devices.

  The `'brdstns'` package is one of several packages planned for storing
and analyzing these types of data, with this package being the first
step: 1) functions in `'brdstns'` download and store raw bird detection
data; 2) functions in `'brdbrain'` will transform the raw data to
provide easier access to temporal, spatial and quality aspects of the
data ; 3) functions in `'brdsong'` will use the data in ‘brdbrain’
format for numerical and graphical analyses investigating patterns of
bird community structure and species activiry, as well as listening
station performance ; and, finally 4) functions in `'brdjlbm'` will
organize information into a web-site presenting the results over time.
The latter will include routines that integrate with a proprietary
photo-gallery software package (*“jAlbum”*) to produce a finished
website. The last aspect is less general and more specific to the
developer’s workflow. Package \#1 is this release. Packages \#2-#4 are
at a mature stage of development but at this time still need to be built
into their respective packages and released.

Sample output from the finished sequence can be seen on the developer’s
web site: [Birdsong](https://kamoloney.org/birdsong/birdnet/)<br>
\#[BirdNET-PI](https://birdnet.cornell.edu/birdnet-pi/)

## Installation

You can install the development version of brdstns from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("kmoloney/brdstns")
```

## Workflow

- **Step \#1**: Build a database of bird listening stations to track.
  See the web article [Stations
  Database](https://kmoloney.github.io/brdstns/articles/StationsDatabase)
  for more details on this process.
  <p>
- **Step \#2**: Download bird detection data and save in an archive
  folder. See the web article
  [XXX](https://kmoloney.github.io/brdstns/articles/StationsDatabase)
  for more details on this process.

## Documentation web site

[brdstns web](https://kmoloney.github.io/brdstns)
