## Cleared second pass should be close to ready

###########################################################
###--- Index for stations parameter list functions
###########################################################
# 1) STNST_P: Create a list of arguments for database management and downloads
# 2) P_MO_CHK: parameter `plist$mymo` is set appropriately
# 3) DTCTS_FNM: Construct the name for an archive of a station's downloaded detections file
###########################################################


###-----------------------
###-- STNST_P: Create a list of arguments for database management and downloads
###-----------------------


#' Create a list of arguments for database management and downloads
#'
#' Constructs a list of parameters to pass to brdstns routines for managing the stations' database file and downloading data.
#'
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for database searches.
#' @param mysrc A short `character` vector of the data source type being used. *Possible values are:*
#' - `"pi"`:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package.
#' - `"puc"`: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#' - `"bw"`:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' @param myid An `integer` that is a unique id number for a specific physical bird listening station.
#' @param myyr An `integer` that selects a year of data to processs. The default is `0` which selects all years. Several functions in the package require a specific year to be entered.
#' @param mymo An `integer` that selects a month of data to process. The default is `0` which selects all months. Several functions in the package require a specific month to be entered
#' @param brdfrm Parameter holding a data frame to pass on to subsequent function calls. The default is `NULL`. Generally to be set internally by package functions.
#' @param myroot A `character` vector providing the root location for data storage. The default is `Aviary`.
#' @param mystnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param mssgs A `boolean` variable determining if function messages are printed to the console. The default value is FALSE.
#'
#' @importFrom utils str
#'
#' @details
#'
#' #### Parameters in list not set directly through function arguments
#' - *ltype:* A `character` vector indicating the type of parameter list, in this case one used by the brdstns package and set to a value of *"stns"*.  It is used purely for informational value.
#'
#' @seealso
#' - [stns_db()] for information on the parameter list arguments in relationship to the structure of the stations' database file *'stations.csv'*
# #' - [bb_db_mo_add()]
# #' - [bw_dwn_mo()]
# #' - [bw_dwn_to_arch_mo()]
# #' - [bw_sqlite_dtcts_dwn_mo()]
# #' - [bw_grphql_dtcts_dwn_mo()]
#'
#'
#'
#'
#' @returns List containing parameters for brdstns routines
#' @export
#'
#' @examples
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' #-----------
#' #-- Don't print messages
#' #-----------
#' myparms<-stns_p("Munn","pi",mystnsf=mystns)
#' #-----------
#' #-- Print messages
#' #-----------
#' myparms<-stns_p("Munn","pi",mystnsf=mystns,mssgs=TRUE)
#' #-----------
#' #-- Change various parameters from their defaults
#' #-----------
#' myparms<-stns_p("Munn","pi",myyr=2026,mymo="9",mystnsf=mystns,mssgs=TRUE)
#' myparms<-stns_p("Munn","pi",myyr=2026,mymo=9,mystnsf=mystns,mssgs=TRUE)
#' myparms<-stns_p("Munn","pi",myyr=2026,mymo=9,myroot="data",mssgs=TRUE)
#' myparms<-stns_p("Munn","bw",myyr=2026,mymo=9,myroot="data",mssgs=TRUE)
stns_p<-function(
    mykey,
    mysrc,
    myid=0,
    myyr=0,
    mymo=0,
    brdfrm=NULL,
    myroot="",
    mystnsf="",
    mssgs=FALSE
    ) {
  if(myroot=="")myroot=stnsroot
  if(myid==0){
    if(stns_db_chk(mystnsf)){
      if(!is.numeric(stn_dfentry(mykey,mysrc,stnsf=mystnsf,mssgs=FALSE))){
        myid=stn_id(mykey,mysrc,stnsf=mystnsf,mssgs=FALSE)
        }
      }
  }
  if(mystnsf==""){
    mystnsf=stns_fp(stnsf=mystnsf,myroot)

  }
  if(myyr!=0){

    if(!p_yr_chk(myyr)){

      return(0)
      }
  }
  if(mymo!=0){
    if(!p_mo_chk(mymo)){
      return(0)
    }
  }
  mydat=list(mykey = mykey,
             mysrc =mysrc,
             myid=myid,
             myyr=myyr,
             mymo=mymo,
             brdfrm=brdfrm,
             myroot=myroot,
             mystnsf=mystnsf,
             ltype="stns")
  if(mssgs)utils::str(mydat)
  mydat=mydat
}




###-----------------------
###- P_MO_CHK: parameter `plist$mymo` is set appropriately
###-----------------------
#' Check to determine if a value for month in a `stn_p` list is acceptable.
#'
#' Parameter values for `plist$mymo` must be a whole number: \{1,...,12\}.
#'
#' @inheritParams stns_p
#'
#' @returns A `boolean` indicating whether the `plist$mymo` parameter value contains a valid month.
#' @export
#'
#' @examples
#' ##-----------------------
#' ##-- Set an acceptable value
#' ##-----------------------
#' p_mo_chk(9)->myresult
#'
#'
#' ##-----------------------
#' ##-- Set an unacceptable value
#' ##-----------------------
#' p_mo_chk("1")
p_mo_chk<-function(mymo){
 # mymo=plist$mymo
  if(is.character(mymo)) {
    status=FALSE
    cat('\nAn acceptable numeric value for \'plist$mymo\' is required to be in the parameter list passed to the function.\n')

  } else {
  if(mymo<1 || mymo>12 || (!mymo %% 1 == 0)){
    cat('\nAn acceptable value for \'plist$mymo\' is required to be in the parameter list passed to the function.\n')
    status=FALSE
  } else {
    status=TRUE
  }
  }
  invisible(status)
}



###-----------------------
###- P_YR_CHK: parameter `plist$myyr` is set appropriately
###-----------------------
#' Check to determine if the parameter value for year in a `stn_p` parmeter list is acceptable.
#'
#' Parameter values for `plist$myyr` must a whole number: \{1999,...,<*current year*>\}. A `character` vector representing a year is not acceptable.
#'
#' @importFrom lubridate year
#'
#' @inheritParams stns_p
#'
#' @returns A `boolean` indicating whether the `plist$myyr` parameter value contains a valid month.
#' @export
#'
#' @examples
#' ##-----------------------
#' ##-- Set an acceptable value
#' ##-----------------------
#' p_yr_chk(2026)->myresult
#'
#' ##-----------------------
#' ##-- Set an unacceptable value
#' ##-----------------------
#' p_yr_chk("1998")
p_yr_chk<-function(myyr){
#  myyr=plist$myyr
  status=TRUE
  if(is.character(myyr)) {
    status=FALSE
    cat('\nAn acceptable numeric value for \'plist$myyr\' is required to be in the parameter list passed to the function.\n')

    } else {
      if(myyr<1999 || myyr>year(Sys.Date()) || (!myyr %% 1 == 0)){
       cat('\nAn acceptable numeric value for \'plist$myyr\' is required to be in the parameter list passed to the function.\n')
       status=FALSE
     } else {
       status=TRUE
      }
    }
  invisible(status)
}

