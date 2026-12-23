### GOOD TO GO
###########################################################
###--- Index for stations utility files
###########################################################
# 1) DTCTS_FLDR_FNM: Construct a path name and file name to archive a station's downloaded detections file
# 2) DTCTS_FNM: Construct the name for an archive of a station's downloaded detections file
###########################################################


###-----------------------
###-- DTCTS_FLDR_FNM: Construct a path name and file name to archive a station's downloaded detections file
###-----------------------

#' Filename with relative path
#'
#' Creates a path/filename string for loading and saving downloaded bird listening station data. The default location is the working directory.
#'
#'
#' @inheritParams dtcts_fnm
#' @inheritParams stn_fldr
#'
#' @details
#' - **Additional required parameters for** '*myparms*' (see [stns_p()])**:**
#'    - **myyr** - A `numeric` that selects a year of data to processs. Must be a whole number between 1999 and `r format(Sys.Date(), "%Y")`.
#'    - **mymo** - A `numeric` that selects a month of data to process. Must be a whole number between 1 and 12.
#'
#' @returns File name with its relative path
#' @export
#'
#' @seealso
#' - [stn_fldr()] - function called by this function that sets the relative path to the file.
#' - [dtcts_fnm()] - function called by this function that sets the file name for detection data.
#' - [stns_p()]  -  information on the structure of the `myparms` parameter list.
#'
#' @examples
#'
#' \dontshow{
#' ##--------------------------
#' ##-- setup temp directory
#' ##--------------------------
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#' mystns=system.file("extdata/Aviary", package = "brdstns")
#' fs::dir_copy(system.file("extdata/Aviary", package = "brdstns"), "Aviary", overwrite = TRUE)
#' }
#' ##--------------------------
#' ##-- Construct filename and path
#' ##--------------------------
#' myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#' dtcts_fldr_fnm(myparms,sbfldr="archives")
#'
#' ##--------------------------
#' ##-- Construct file name and path
#' ##--   Stations database file
#' ##--   "stations.csv"
#' ##--   in non-default location.
#' ##--------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#' myparms$mystnsf=mystns
#' dtcts_fldr_fnm(myparms,sbfldr="archives",extn=".rds")
#'
#' \dontshow{
#' unlink("Aviary", recursive = TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
#'
dtcts_fldr_fnm<-function(myparms,
                         sbfldr="",
                         extn=".csv",setDir=FALSE){
  thepath= stn_fldr(myparms=myparms,sbfldr=sbfldr,setDir = setDir)
  return(dtcts_fnm(myparms,mypath = thepath,extn=extn))
}

###-----------------------
###-- DTCTS_FNM:  Construct the name for an archive of a station's downloaded detections file
###-----------------------

#' Constructs the name for a station's data files.
#'
#' File names are based on the arguments to the function, which includes `myyr`, `mymo`, and `mysrc` from the `myparms` list,
#' as well as the station's name obtained from the "stations.csv" database.<p>
#' The constructed file name is of the form: *"`myr`-`mymo`-`myinsert`-`station_name`-`mysrc`.`extn`"*.
#'
#' @inheritParams stns_add_p
# #' @param myparms Parameter list defining brdbrain data to save or load
#' @param mypath Relative path to file (optional)
#' @param myinsert A `character` vector containing a descriptive phrase for the data type. The string is inserted between date and station information in the file name. The default value is *"detections"*.
#' @param extn  File extension for the file containing the data (default of ".csv")
# #' @param stnsf  File name and relative path to the stations database with the default being 'Aviary/brddat/stations.csv'.
# #' The default is changed by entering a different file name and path through this parameter.
# #' The stations database is used to determine the station name used in producing the file names used by the brdstns package.
# #' (See [stns_p()] and [stns_db()] for more information.)
#'
#' @details
#' - **Additional required parameters for** '*myparms*' (see [stns_p()])**:**
#'    - **myyr** - A `numeric` that selects a year of data to processs. Must be a whole number between 1999 and `r format(Sys.Date(), "%Y")`.
#'    - **mymo** - A `numeric` that selects a month of data to process. Must be a whole number between 1 and 12.
#'
#'
#' @returns Filename with the option of including the relative path to the file.
#' @export
#'
#' @seealso
#' - [stns_p()] -  information on the structure of the `myparms` parameter list.
#' - [stns_db()] -  information on the stations database structure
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
#' mystns=system.file("extdata/Aviary", package = "brdstns")
#' fs::dir_copy(system.file("extdata/Aviary", package = "brdstns"), "Aviary", overwrite = TRUE)
#' }
#' ##--------------------------
#' ##-- Filename
#' ##--------------------------
#' myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#' dtcts_fnm(myparms)
#' ##--------------------------
#' ##-- Filename with stations.csv file in non-default location
#' ##--------------------------
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparms$mystnsf=mystns
#' dtcts_fnm(myparms,extn=".rds")
#' dtcts_fnm(myparms,mypath="data/subfldr",extn=".rds")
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
dtcts_fnm<-function(myparms,mypath="",myinsert="detections",extn=".csv"){
  if(myparms$mymo==0 || myparms$myyr==0){
    cat('\nA value for `myparms$myyr` and `myparms$mymo` must be set in the parameter list.\n')
    cat("\n")
    return(0)
  }
  thehdr=paste (myparms$myyr,moStr(myparms$mymo),myinsert,sep = "-")
  thestn=stn_station_p(myparms)
  mysfx=myparms$mysrc
  fname=stn_fnm_bld(pth=mypath,hdr=thehdr,stn=thestn,sfx=mysfx,extn=extn)
  return(fname)
}
