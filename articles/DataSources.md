# Data Sources

There are a number of publicly available data sources for bird listening
stations. The focus of this R-package is to leverage data from stations
that listen continuously, analyze songs to indentify species, and have
readily availalbe data for exploring bird detections as determined by
bird calls over time. This includes not only data downloadable from the
web through API’s, but also data that can be obtained from at-home
devices.  
The `'brdstns'` package is one of several packages planned for storing
and analyzing these types of data, with this package being the first
step: 1) download and store bird detection data (`'brdstns'`).
Subsequent packages will 2) transform the raw data to provide easier
access to temporal, spatial and quality aspects of the data
(`'brdbrain'`); 3) provide numerical and graphical analyses of the data
output by step-2, investigating patterns of bird community and species
activities, as well as listening station preformace (`'brdsong'`); and
4) organize information into a web-site presenting the results over time
(`'brdjlbm'`). The latter will include routines that will integrate with
a proprietary photo-gallery software package (“jAlbum”) to produce a
finished website. The last aspect is less general and more specific to
the developer’s workflow. Package \#1 is this release. Packages 2-4 are
at a mature stage of development but still need to be built into their
respective packages.

[BirdNET-PI](https://birdnet.cornell.edu/birdnet-pi/)

### Bird Listening Station Devices

![Short accessible description](figs/RaspberryPI.jpg)

BirdNET-PI Station

#### BirdNET-PI hosted on the Raspberry-PI

### Data Sources
