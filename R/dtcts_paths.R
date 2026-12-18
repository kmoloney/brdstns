###########################################################
###--- Index for stations utility files
###########################################################
# 1) DTCTS_FLDR: Construct a path name to archive a station's downloaded detections file
# 2) DTCTS_FLDR_FNM: Construct a path name and file name to archive a station's downloaded detections file
# 3) DTCTS_FNM: Construct the name for an archive of a station's downloaded detections file
###########################################################


###-----------------------
###-- DTCTS_FLDR: Construct a path name to archive a station's downloaded detections file
###-----------------------

#' Produce a folder path using a parameter list
#'
#' Creates a relative path for a folder containing station data source. The path is built off of the station namee and data source.
#' The default root of the path is 'data'. A subfolder can be added to the folder path.
#'
#' @param parmlst List of station parameters set with 'bw_parmlist()'
#' @param sbfldr Subfolder where data will be stored.  This is usually 'data/stnm/stnm-src/sbfldr'
#' @param root Root folder for station data.  The default root is the folder 'data' in the working directory.
#' @param stnf  File name and relative path to the staions database with default being 'data/brddat/stations.csv'.
#' The default is changed by entering a different file name path.
#'
#' @returns
#' @export
#'
#' @seealso
#' - [stns_p()]
#' - [stn_fnm()]
# #' - [fldrfnmp()]
#' - [stns_db()]

#'
#' @examples
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' myparm=stns_p("Munn","pi",2026,3)
#' dtcts_fldr(myparm,stnf=mystns)
# #' dtcts_fldr(myparm,"archives",stnf=mystns)
# #' stn_fldr(myparm,"archives",root="data",stnf=mystns)
dtcts_fldr<-function(parmlst,
                     sbfldr="",
                     root="data",
                     stnf=""){
  thestn  = stn_station_p(parmlst,stnsf=stnf)
  thepath = stn_fldr(myroot = parmlst$myroot,stn =thestn, sfx =parmlst$mysrc, sbfldr =sbfldr)
  if(!file.exists(thepath)){
    dir.create(thepath,recursive = TRUE,showWarnings = FALSE)
    print(paste("New data directory created: ",thepath,sep=""))
  }
  return(thepath)
}

###-----------------------
###-- DTCTS_FLDR_FNM: Construct a path name and file name to archive a station's downloaded detections file
###-----------------------


#' Set filename with path
#'
#' @param myparms List of station parameters set with 'bw_parmlist()'
#' @param sbfldr Subfolder where data will be stored.  This is usually 'data/stnm/stnm-src/sbfldr'
#' @param root  Root folder for station data.  The default root is the folder 'data' in the working directory.
#' @param extn File extension for the file containing the data (default of ".csv")
#' @param stnf File name and relative path to the staions database with default being 'data/brddat/stations.csv'.
#' The default is changed by entering a different file name path.
#'
#' @returns File name with its relative path
#' @export
#'
#' @seealso
#' - [dtcts_fldr()]
#' - [dtcts_fnm()]
#' - [stns_p()]
#'
#' @examples
#' myparms=stns_p("Cedar_Cottage","puc",myyr=2026,mymo=9)
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' dtcts_fldr_fnm(myparms,sbfldr="archives",stnf=mystns)
dtcts_fldr_fnm<-function(myparms,
                         sbfldr="",
                         root="data",
                         extn=".csv",
                         stnf=""){
  thepath= dtcts_fldr(parmlst=myparms,sbfldr=sbfldr,root=root,stnf=stnf)
  return(dtcts_fnm(myparms,mypath = thepath,extn=extn,stnsf=stnf))
}

###-----------------------
###-- DTCTS_FNM:  Construct the name for an archive of a station's downloaded detections file
###-----------------------


#' Constructs the name for a station's downloaded detections file
#'
#' Creates a file name based on a list containing parameters describing the data to obtain.  See help for 'bw_plst_set()' for more details.
#' - Required variables in myparms to create a file name are short station name ('mykey'), source of the station data ('mysrc'), the year of the data ('myyr') and the month of the data ('mymo').
#'
#'
#' @param myparms Parameter list defining brdbrain data to save or load
#' @param mypath Path to file (optional)
#' @param extn  File extension for the file containing the data (default of ".csv")
#' @param stnsf  File name and relative path to the staions database with default being 'data/brddat/stations.csv'.
#' The default is changed by entering a different file name path.
#'
#' @returns Filename with the option of including the relative path to the file the path argument is included in the function call.
#' @export
#'
#' @seealso
#' - [stns_p()]
#' - [stns_db()] - for information on the stations database structure
#'
#' @examples
#' myparms=stns_p("Cedar","puc",myyr=2026,mymo=9)
#' dtcts_fnm(myparms)
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' dtcts_fnm(myparms,extn=".rds",stnsf=mystns)
#' dtcts_fnm(myparms,mypath="data/subfldr",extn=".rds",stnsf=mystns)
dtcts_fnm<-function(myparms,mypath="",extn=".csv",stnsf=""){
  thehdr=paste (paste(myparms$myyr,"-",sep=""),moStr(myparms$mymo),"-detections",sep = "")
  thestn=stn_station_p(myparms,stnsf=stnsf)
  mysfx=myparms$mysrc
  if(myparms$bbdat)mysfx="bb"
  fname=stn_fnm(pth=mypath,hdr=thehdr,stn=thestn,sfx=mysfx,extn=extn)
  return(fname)
}
