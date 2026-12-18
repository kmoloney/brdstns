
###########################################################
###--- Index for stations utility files
###########################################################
# 1)STN_FLDR: Create a folder path
# 2) STN_FNM: Create a filename with option to include path
###########################################################


###-----------------------
###-- STN_FLDR: Create a folder path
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
#'
#' @return Path to a data folder
#' @export
#'
#' @examples
#' stn_fldr(myroot="myroot",stn="stn",sfx="sfx",sbfldr="sbfldr")
#' stn_fldr(stn = "Munn",sbfldr = "archives", sfx = "bw")
#' stn_fldr(stn = "Munn",sbfldr = "archives")
#' stn_fldr(stn = "Munn")
#' stn_fldr()
#'
stn_fldr <- function (myroot = "Aviary",stn = "", sfx = "", sbfldr = "")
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
###-- STN_FNM: Create a filename with option to include path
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
#'
#' @return    File Name including path
#' @export
#'
#' @examples
#' stn_fnm(pth="pth",stn="stn", sfx = "sfx",hdr = "hdr",extn=".ext")
#' stn_fnm("data/Munn/Munn-pi/archives","Munn", sfx = "pi",hdr = "2024-05-12-detections")
#' stn_fnm(stn = "Munn", sfx = "pi",hdr = "2024-05-12-detections")
#'
stn_fnm <- function ( pth = "", hdr = "",stn ="", sfx = "", extn = ".csv")
{
  if(sfx != "")sfx = paste("-",sfx,sep="")
  if(hdr != "")hdr = paste(hdr,"-",sep="")
  flnm = paste(hdr, stn, sfx, extn, sep = "")
  if(pth == "") {
    return(flnm)
  } else {
    return (file.path(pth,flnm,fsep = .Platform$file.sep) )}
}
