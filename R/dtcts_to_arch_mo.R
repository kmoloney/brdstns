#' Saves a month of raw bird song data to archive folders
#'
#' Downloaded data attached to the 'myparms' list argument is saved in subfolders to the listening station folder as ".csv" and ".rsd" files.
#' - The CSV file is saved in an "archives-csv" subfolder.
#' - The RSD file is saved in an "archives" subfolder
#'
#' @param myparms List of parameters defining data to be saved as well as raw file of monthly data
#'
#' @returns Parameter list as pass through
#'
#' @seealso [stns_p()]
#'
#' @export
#'
#' @examples
#'myparms=stns_p("Munn","bw",myyr=2026,mymo=03)
dtcts_to_arch_mo <-function(myparms){
  myBirds=myparms$brdfrm
    ##---------------------
    ##---save download as ".csv"
    ##---------------------
  svpath=dtcts_fldr(myparms,sbfldr="archives-csv",root=myparms$myroot)
  svfilenm=dtcts_fldr_fnm(myparms,sbfldr = "archives-csv",extn=".csv")
  utils::write.csv(myBirds,svfilenm, row.names = FALSE)
  print(paste("Archive file saved to: ",svfilenm, sep=""))
  ##---------------------
  ##---save download as ".csv"
  ##---------------------
  svpathRDS=dtcts_fldr(myparms,sbfldr="archives",root=myparms$myroot)
  svfilenmRDS=dtcts_fldr_fnm(myparms,sbfldr = "archives",extn=".rds")
  saveRDS(myBirds, svfilenmRDS)
  print(paste("Archive file saved to: ",svfilenmRDS, sep=""))
  return(myparms)
}

