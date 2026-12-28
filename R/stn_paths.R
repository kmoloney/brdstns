
###########################################################
###--- Index for stations utility files
###########################################################
# 1) STN_FLDR: Construct a path name to archive a station's downloaded detections file
# 2) STN_FLDR_BLD: Create a folder path
# 3) STN_FNM_BLD: Create a filename with option to include path
###########################################################

### FUNCTION IS GOOD
###-----------------------
###-- STN_FLDR: Construct a path name to archive a station's downloaded detections file
###-----------------------

#' Create a folder path for storing a bird listening station's data based on the station name and source
#'
#' Creates a relative path for a folder to contain downloaded bird listening station data and subsequent data transformations, and output of analyses.
#' The path is built off of the station name and data source.
#' The default root of the path is  'Aviary', the `<dataroot>`, under the current working directory. The default folder location can be changed through the parameter list built using [stns_p()].Subfolders can be added to the main folder path.
#'
#' @inheritParams dtcts_fnm
#' @param sbfldr A `character vector for producing a subfolder or nested subfolders under the main station directory.  This is usually '<dataroot>/stnm/stnm-src/sbfldr'
#' @param setDir A `boolean` with default of `FALSE`.  When `TRUE`,  directories in the path will be created recursively, if they don't already exist.
#'
#' @importFrom fs dir_copy dir_tree
#'
#' @returns Folder path for a station's data in the form `"<dataroot>/station/station-src/"`
#' @export
#'
#' @seealso
#' - [dtcts_fnm()] - related function that provides a filename for a downloaded datafile.
#' - [dtcts_fldr_fnm()] - a convenience function that sets a file name and path by linking together [stn_fldr()] and [dtcts_fnm()].
#' - [stns_p()] - for information on the function used to produce the parameter list argument.
#' - [stns_db()] - for information on the stations.csv database which provides the station name for path building.
#'
#' @examples
#' \dontshow{
#' ##--------------------------
#' ##-- setup temp directory
#' ##--------------------------
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#' myfile=system.file("extdata/stations.csv", package = "brdstns")
#' dir.create("Aviary/brddat", recursive = TRUE)
#' fs::file_copy(myfile, "Aviary/brddat/stations.csv", overwrite = TRUE)
#' }
#' ##--------------------------
#' ##-- Initial directory structure
#' ##--------------------------
#' fs::dir_tree()
#' ##--------------------------
#' ##--Folder for station registered
#' ##-- in stations database at
#' ##-- standard location.
#' ##--  Create directory.
#' ##--------------------------
#' myparm=stns_p("Cedar","puc")
#' stn_fldr(myparm,setDir=TRUE)->thepath
#' cat('The path: "',thepath,'"',sep="")
#' fs::dir_tree()
#' ##--------------------------
#' ##-- Get path for new station, but
#' ##-- don't create the directory
#' ##--------------------------
#' myparm=stns_p("Trailridge","bw")
#' stn_fldr(myparm,sbfldr="archive")->thepath
#' cat('The path: "',thepath,'"',sep="")
#' fs::dir_tree()
#' ##--------------------------
#' ##-- Create the directory
#' ##--------------------------
#' stn_fldr(myparm,setDir=TRUE)->thepath
#' cat('The path: "',thepath,'"',sep="")
#' fs::dir_tree()
#' ##--------------------------
#' ##-- New station with subfolder
#' ##-- with directory structure saved
#' ##--------------------------
#' myparm=stns_p("Munn","bw")
#' stn_fldr(myparm,sbfldr="detections",setDir=TRUE)->thepath
#' cat('The path: "',thepath,'"',sep="")
#' fs::dir_tree()
#' ##--------------------------
#' ##-- Stations database
#' ##-- in non-default location.
#' ##-- No directory created.
#' ##--------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparm=stns_p("Munn","pi",mystnsf=mystns)
#' stn_fldr(myparm)->thepath
#' cat('The path: "',thepath,'"',sep="")
#' fs::dir_tree()
#' ##--------------------------
#' ##-- Unregistered station.
#' ##-- No directory created.
#' ##--------------------------
#' myparm=stns_p("Unknown","puc")
#' stn_fldr(myparm)->thepath
#' cat('The path: "',thepath,'"',sep="")
#'
#' \dontshow{
#' unlink("Aviary", recursive = TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#'
#' ##--------------------------
#' ##-- remove temp directory
#' ##--------------------------
#'
#' }
#'
#'
stn_fldr<-function(myparms,
                   sbfldr="",setDir=FALSE){
  thestn  = stn_station_p(myparms)
  thepath = stn_fldr_bld(myroot = myparms$myroot,stn =thestn, sfx =myparms$mysrc, sbfldr =sbfldr)
  if(!file.exists(thepath) & setDir){
    dir.create(thepath,recursive = TRUE,showWarnings = FALSE)
    print(paste("New data directory created: ",thepath,sep=""))
  }
  return(thepath)
}

###-----------------------
###-- STN_FLDR_BLD: Create a folder path
###-----------------------
#' Create folder path for data file storage
#'
#' Produces a relative path name under the working directory based on root path ("myroot"), station name ("stn"),
#' station type ("sfx"), and subfolder ("sbfldr"), i.e., "myroot/stn/stn-sfx/sbfldr"
#'
#' @param myroot Starting directory for path  holding data for the project with the root being the working directory
#' @param stn Bird detection station name
#' @param sbfldr Subfolder for holding data, e.g., "downloads", "archives", etc.
#' @param sfx  The suffix represents the source of the station data data:
#' - *"pi": * BirdNET-Pi data obtained directly from its SQLite database
#' - *"bw": *  BirdNET-Pi data obtained by download from Birdweather.com
#' - *"puc": *  PUC data obtained by download from Birdweather.com
#' @noRd
#' @return Path to a data folder
# #' @export
#'
# #' @examples
# #' stn_fldr_bld(myroot="myroot",stn="stn",sfx="sfx",sbfldr="sbfldr")
# #' stn_fldr_bld(stn = "Munn",sbfldr = "archives", sfx = "bw")
# #' stn_fldr_bld(stn = "Munn",sbfldr = "archives")
# #' stn_fldr_bld(stn = "Munn")
# #' stn_fldr_bld()
# #'
stn_fldr_bld <- function (myroot = "Aviary",stn = "", sfx = "", sbfldr = "")
{
  fldr_path = myroot
  if(sfx != "") sfx = paste("-",sfx, sep = "")

  if(stn != ""){
    if (sbfldr == "") {
      if (sfx == ""){
        fldr_path =  file.path(fldr_path,stn,  fsep = .Platform$file.sep)                  #paste("data/", stn, "/", sep = "")
      } else {
        fldr_path =  file.path(fldr_path,stn, paste(stn,sfx,sep = ""), fsep = .Platform$file.sep) } #paste("data/", stn, "/", stn, sfx,"/", sep = "")}
    } else {
      if (sfx != ""){
        fldr_path = file.path(fldr_path,stn, paste(stn,sfx,sep = ""), sbfldr, fsep = .Platform$file.sep)       # paste("data/", stn, "/", stn,sfx,"/", sbfldr, "/", sep = "")
      } else {
        fldr_path =  file.path(fldr_path,stn,  sbfldr, fsep = .Platform$file.sep) #paste("data/", stn, "/", sbfldr, "/", sep = "")
      }
    }
  } else {
    if (sbfldr != "") fldr_path = file.path(fldr_path,sbfldr, fsep = .Platform$file.sep)
  }
  return(fldr_path)
}

###-----------------------
###-- STN_FNM_BLD: Create a filename with option to include path
###-----------------------


###---
#' Create a filename with included path
#'
#'
#' Create a filename for opening or
#'   saving a bird detection station data file
#'
#' @param pth  Path to file
#' @param stn  Name of detection station
#' @param hdr  Prefix to add to file name
#' @param sfx  Suffix to add to file name
#' @param extn File extension type, e.g., ".txt" or ".csv"
#' @noRd
#' @return    File Name including path
# #' @export
#'
# #' @examples
# #' stn_fnm_bld(pth="pth",stn="stn", sfx = "sfx",hdr = "hdr",extn=".ext")
# #' stn_fnm_bld("data/Munn/Munn-pi/archives","Munn", sfx = "pi",hdr = "2024-05-12-detections")
# #' stn_fnm_bld(stn = "Munn", sfx = "pi",hdr = "2024-05-12-detections")
# #'
stn_fnm_bld <- function ( pth = "", hdr = "",stn ="", sfx = "", extn = ".csv")
{
  if(sfx != "")sfx = paste("-",sfx,sep="")
  if(hdr != "")hdr = paste(hdr,"-",sep="")
  flnm = paste(hdr, stn, sfx, extn, sep = "")
  if(pth == "") {
    return(flnm)
  } else {
    return (file.path(pth,flnm,fsep = .Platform$file.sep) )}
}
