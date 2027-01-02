# Data Sources

There are two primary sources of bird identification data that are
currently processed by the `'brdstns'` package, *BirdNET-Pi* stations
and *PUC* stations. Other stations exist, but the availability of
suitable data for analysis is more limited, either because it is
unavailable over the web or does not provide adquate information about
the bird detections reported. This of course can change as the existence
of bird identification devices that are broadly used outside of the
scientific community is relatively recent and the number of
bird-listening identification platforms and number of online stations is
growing rapidly.  

The core software for BirdNET-Pi devices is open source and is built off
of the BirdNET AI acoustical models developed in collaboration by the
[Cornell University K. Lisa Yang Center for Conservation Bioacoustics
and the Chemnitz University of
Technology](https://birdnet.cornell.edu/).

### BirdNET-Pi Stations

![Short accessible description](figs/RaspberryPi.jpg)

BirdNET-Pi Station

- **Hardware**: BirdNET-Pi stations are do-it-yourself bird
  identification stations built using a Raspberry-Pi single-board
  computer as the core. There are several useful sources of information
  explaining how to build a BirdNET-Pi station from scratch on the web.
  The [BirdNET](https://birdnet.cornell.edu/birdnet-pi/) website is a
  good starting point for seeing how this is done, as it points to
  several online resources for building a BirdNET-Pi device and
  installing software.  
    
- **Software**: The core software for BirdNET-Pi devices is open source
  and is built off of the BirdNET AI acoustical models as mentioned
  above. There are three major forks of the BirdNET-PI software that
  have been developed and used in building BirdNET-Pi stations:  
    

| Fork | Approximate Release Date | Status | GitHub Code |
|----|----|----|----|
| BirdNET-Pi: Enhanced Version | March 2026 | Under active development | [zach7036](https://github.com/zach7036/BirdNET-Pi-Enhanced-Version) |
| Nachtzuster | February 2024 | Last commit: February 2026 | [Nachtzuster](https://github.com/Nachtzuster/BirdNET-Pi) |
| McGuire | October 2021 | Deprecated | [McGuire](https://github.com/mcguirepr89/BirdNET-Pi) |

- **Data Storage**: Bird detection data is stored on-board the
  BirdNET-Pi station in an SQLite database. The database for the
  detections is located in a folder under the administrator’s home
  directory at *“~/BirdNET-Pi/scripts/bird.db”*.  
    
  The BirdNET-Pi administrator can also arrange for the station to
  report detections to [Birdweather.com](https://app.birdweather.com), a
  site that makes data from BirdNET-Pi and PUC stations freely available
  to the public. The data can be accessed through the website, via
  GraphQL and RESTful APIs and by downloading directly from the “Data
  Explorer” page on the Birdweather.com site.

- **Earliest BirdNET-Pi detection reported by Birdweather:** 2021-08-31
  at 17:00:00  

------------------------------------------------------------------------

### Birdweather PUC Stations

![Short accessible description](figs/Puc-iPhoneSmall.jpg)

PUC Station

  
- **Hardware**:The Birdweather PUC is a self-contained, “AI powered
bioacoustics platform”, as described by the
[Birdweather.com](https://birdweather.com) website. It can be run off of
batteries or through a USB-C power supply. The device itself is
weatherproof so it can be mounted permanently outdoors.

- **Software**: Provided by the device manufacturer with updates pushed
  to the device.

- **Data Storage**: Detections are reported to
  [Birdweather.com](https://app.birdweather.com), as indicated in the
  description of the BirdNET-Pi device above. The data can be accessed
  through the website, via GraphQL and RESTful APIs and by downloading
  directly from the “Data Explorer” page on the Birdweather.com site.

- **Earliest Birdweather PUC detection reported by Birdweather:**
  2021-08-31 at 21:10:49

A little history on the Birdweather PUC in a quote from the [Fat
Birder](https://fatbirder.com/articles/introducing-birdweather-and-birdweather-puc/)
website: “Tim’s own BirdWeather Station (#1) in Moss Beach, CA has been
active, almost continuously, since the fall of 2021.” This was an
article posted sometime in the Fall of 2023. The kickstarter page
pointed to in the article indicates that the first Birdweather PUCs were
planned to be commercially available sometime in December 2023.
