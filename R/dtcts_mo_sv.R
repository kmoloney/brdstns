### GOOD TO GO

########################################
# 1) DTCTS_MO_SV: Save one month of bird listening station data
########################################
#' Download and save a month of listening station data
#'
#' Calls functions to query a PUC or BirdNET-Pi database for one month of data.
#' BirdNET-PI can be sourced either directly from an SQLite database (`src` = *"pi"*) or from birdweather.com (`src` = *"bw"*).
#' PUC data is obtained from birdweather.com (`src` = "puc"). <br><br>
#' When `src` = *"pi"*, `mydbfile` can be used to specify a name and path of a BirdNET-PI SQLite database to load. The default value for `mydbfile` of an empty string "" results in an 'open.file()' dialogue.
#' Once data are downloaded they are attached to the `myparms` list variable `brdfrm`.
#' Downloaded data are also saved as a dataframe as ".csv" and ".rsd" files, depending on the settings
#' of the `svCSV` and `svRDS` arguments.
#' - A CSV file is saved in an "archives-csv" subfolder.
#' - An RSD file is saved in an "archives" subfolder
#'
#'
#' @inheritParams sql_dwn
#' @inheritParams stns_add_p
#' @inheritParams dtcts_arch
#' @returns myparms with downloaded data attached
#' @export
#'
#' @importFrom fs dir_tree file_copy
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
#' dir.create("Aviary/brddat", recursive = TRUE)
#' myfile=system.file("extdata/Munn_2025_sub.db", package = "brdstns")
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' fs::file_copy(mystns, "Aviary/brddat/stations.csv", overwrite = TRUE)
#' }
#'
#' ##--------------------------
#' ##-- Aviary parameter list and data directories before downloading and saving data
#' ##--------------------------
#' fs::dir_tree()
#' myparms=stns_p("Munn","pi",myyr=2025,mymo=6)
#' str(myparms, max.level = 1,digits.d=7, vec.len = 2)
#' ##--------------------------
#' ##-- Aviary parameter list after downloading data
#' ##--------------------------
#' dtcts_mo_sv(myparms,mydbfile=myfile)->myparms
#' str(myparms, max.level = 1,digits.d=7, vec.len = 2)
#' ##--------------------------
#' ##-- Aviary data directories after saving example download
#' ##--------------------------
#' fs::dir_tree()
#' myBirds=myparms$brdfrm
#' ##--------------------------
#' ##-- Two arbitrarily chosen rows of the downloaded data (in column form)
#' ##--------------------------
#' str(myBirds[c(25,39),], max.level = 1,digits.d=7, vec.len = 2)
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
dtcts_mo_sv<-function(myparms,mydbfile="",svCSV=TRUE,svRDS=TRUE){
  dtcts_mo(myparms,mydbfile=mydbfile) ->myparms
  dtcts_arch(myparms,svCSV=TRUE,svRDS=TRUE)
}
