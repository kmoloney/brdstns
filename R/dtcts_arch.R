########################################
###--- Index for functions downloading detections using GraphQL
# 1) DTCTS_ARCH: Saves a month of raw bird song data to archive folders
########################################
#' Saves a month of raw bird song data to archive folders
#'
#' Downloaded data attached to the 'myparms' list argument is saved in subfolders to the listening station folder as ".csv" and ".rsd" files.
#' - The CSV file is saved in an "archives-csv" subfolder.
#' - The RSD file is saved in an "archives" subfolder
#'
#' @inheritParams stns_add_p
#' @param svCSV A `boolean` when TRUE the function will save a ".csv" file of the download data.
#' @param svRDS A `boolean` when TRUE the function will save an ".rds" file of the download data.
# #' @param myparms List of parameters defining data to be saved as well as raw file of monthly data
#' @details
#' - **Optional parameters for '`myparms`'** (see [stns_p()])**:**
#'    - `myyr` - An `integer` that selects a year of data to processs. It is used in construcing the file name for the saved file. Can be used even if `mymo`=0
#'    - `mymo` - An `integer` that selects a month of data to process. It is used in construcing the file name for the saved file and requires a valid value for `myyr`.
#'
#' @returns Parameter list as pass through
#'
#' @seealso [stns_p()]
#' @noRd
# #' @export
# #'
# #' @examples
# #' myparms=stns_p("Munn","bw",myyr=2024,mymo=3)
dtcts_arch <-function(myparms,svCSV=TRUE,svRDS=TRUE){
  myBirds=myparms$brdfrm
    ##---------------------
    ##---save download as ".csv"
    ##---------------------
if(svCSV){
#  svpath=stn_fldr(myparms,sbfldr="archives-csv")
  svfilenm=dtcts_fldr_fnm(myparms,sbfldr = "archives-csv",extn=".csv",setDir=TRUE)
  utils::write.csv(myBirds,svfilenm, row.names = FALSE)
  print(paste("Archive file saved to: ",svfilenm, sep=""))
 }
  ##---------------------
  ##---save download as ".rds"
  ##---------------------
if(svRDS){
  # svpathRDS=stn_fldr(myparms,sbfldr="archives")
  svfilenmRDS=dtcts_fldr_fnm(myparms,sbfldr = "archives",extn=".rds",setDir=TRUE)
  saveRDS(myBirds, svfilenmRDS)
  print(paste("Archive file saved to: ",svfilenmRDS, sep=""))
  }
  invisible(myparms)
}

