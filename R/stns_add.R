# pass number 3: seems complete

###--- Index for functions adding stations to stations database file
# 1) STNS_ADD: individual argument version
# 2) STNS_ADD_P: parameter list version
###---

###-----------------------
###-- Stns_add: individual argument version for adding a station to stations database file
###-----------------------


#' Add station to stations' database using individual arguments
#'
#' A station is added to stations' database using inidividual arguments. (see [stns_add_p()])for the equivalent function using a parameter list).  Parameters must include the KEY values 'myparms$stnkey' and 'myparms$src'.
#'
#'
#' @param mykey A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' @param mysrc station type for data, i.e., "puc", "bw" or "pi" Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value.
#' @param myid An `integer` that is a unique id number for a specific physical bird listening station.
#' - For **"puc"** and **"bw"**: When adding a new station a value for this parameter must be entered that is associated with the ID number given to the station by the administrators at Birdweather.com.
#'   The number can be found either in the Birdweather.app on a phone or tablet or online at  [Birdweather.com](https://app.birdweather.com).
#' - For **"pi"**: This should be set to 0 for a new station, the default; 'stns_add_p()' will provide the next available integer for pi stations starting with '1' for the first "pi" station added.
#' @param mystation A `character` vector providing a full name for the station if it differs from '`myparms$mykey`'. The default is to set the full station name to '`myparms$mykey`'.
#' @param mystnsf A `character` vector of the path to the stations' database. The default is "Aviary/brddat/stations.csv". See [stns_db()] for more information.
#' @param root Root directory for saving data, default is 'Aviary' and should be kept in most cases.
#' @param myquery A `boolean` with a default of '`TRUE`'. When the value is '`TRUE`' the function will prompt for permission to create a new '*stations.csv*' file if one doesn't currently exist.
#' A value of '`FALSE`' should only be used when creating examples in the source code.
#
#'
#'
#' @returns One row dataframe containing station information.
#' @export
#'
#' @seealso
#' - [stns_add_p()] is equivalent to 'stns_add()' but uses a parameter list as an argument instead of individual parameters.
#'
#' @examples
#' \dontshow{
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#' }
#'##---------------------
#'##---- Add new station when no stations database file exists yet
#'##---------------------
#' stns_add(mykey="Trailridge",mysrc="bw",myid=19977,
#'           mystnsf="Aviary/brddat/stations.csv",myquery=FALSE)
#' fs::dir_tree()
#'##---------------------
#'##---- Add a second station when stations database file already exists
#'##---------------------
#' stns_add(mykey="Munn",mysrc="bw",myid=3327,mystnsf="Aviary/brddat/stations.csv",myquery=FALSE)
#' fs::dir_tree()
#'##---------------------
#'##---- Show the contents of the resulting stations.csv file
#'##---------------------
#' df <- read.csv("Aviary/brddat/stations.csv")
#' print("Primary data:")
#' print(head(df[,1:11]), row.names = FALSE, right = FALSE)
#' print("Secondary data:")
#' print(head(df[,12:15]), row.names = FALSE, right = FALSE)
#' \dontshow{
#' unlink("Aviary", recursive = TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
#'
stns_add<-function(mykey,mysrc,myid=0,mystation="",mystnsf="",root="",myquery=TRUE){
 newOK=TRUE
 newDB=FALSE
##-------
##-- check to see if station already exists in database
##-------
 if(stns_db_chk(stnsf=mystnsf)){ ### NOTE: need to add checks for NAME when pi and bw overlap if updating pi
   if(stns_stnkey_chk(mykey,stnsf=mystnsf) & stns_id_chk(myid,stnsf=mystnsf) ){
     newOK=FALSE
     print("Station KEY and SRC combination already exists in database")
     }
 }
 ##-------
 ##-- check to see if station src is acceptable
 ##-------
 if(!stns_src_chk(mysrc)) newOK=FALSE
 ##-------
 ##-- check to see if id value included for a "puc" or "bw" station
 ##-------
if(mysrc=="puc" || mysrc=="bw") {
 if(myid<1) {cat('Stations with a source of "puc" or "bw" require an ID number to be registered in the database')
   newOK=FALSE}
}
 if(!newOK)return(0)
 ##-------
 ##-- create new station entries
 ##-------
  if(mysrc=="puc" || mysrc=="bw") {
   stn_new_gql(mykey,mysrc,myid,mystation,stnsf=mystnsf)->newstation
    if(!is.data.frame(newstation)){
      cat(paste0('Warning: Station with an id of "', myid, '" is not a "puc" or "bw" station.\n'))
      cat(paste0("Warning: Station not saved.\n"))
      return(0)
      }
 }
  if(mysrc=="pi"){
    stn_new_sql(mykey,mysrc,mystation,stnsf=mystnsf)->newstation
  }
 ##-------
 ##-- add new stations to stations.csv database
 ##-------
 mydbp=stns_fp(stnsf=mystnsf,root)
 if(!stns_db_chk(stnsf=mystnsf)){
     choice <- if (myquery) {
       menu(c("Yes", "No"), title = paste("Create new stations.csv file at: ",stns_fp(stnsf=mystnsf),"?",sep=""))
     } else {
       choice<- 1L # Default choice for non-interactive mode
         }



     #  menu(c("Yes", "No"), title = paste("Create new stations.csv file at: ",stns_fp(stnsf=mystnsf),"?",sep=""))
   if(choice==1){
     newDB=TRUE
     mypath=sub("/stations.csv","",mystnsf)
     dir.create(mypath, recursive = TRUE, showWarnings = TRUE)
     }
   if(choice==2){
     return(0)
   }
   dfdummy=stns_dfdummy()
   utils::write.csv(dfdummy[0,],mystnsf, row.names = FALSE)
   rm(dfdummy)
 }
if(!newDB){
 mystndb= stns_db(mydbp)
 newstation= rbind(mystndb,newstation)
}
 utils::write.csv(newstation,mydbp, row.names = FALSE)
 ##-------
 ##-- create folder structure for data downloads
 ##-------
  stn_dirset(newstation,root)
savestation=newstation
  }


###-----------------------
###-- Stns_add_p: parameter list version for adding a station to stations database file
###-----------------------
#' Add station to stations' database using a parameter list as an argument
#'
#' A station is added to stations' database using a parameter list as the main argument (see [stns_p()] for more information).  Parameters must include the KEY values 'myparms$stnkey' and 'myparms$src'.
#'
#'
#' @param myparms A `list` containing parameters for functions accessing data for physical bird listening stations.  See help for '[stns_p()]' for information on the contents of the parameter list.
#' Two key value parameters that are always required are listed below.  For some functions additional parameters are required and will be listed in the details section.
#' - **`mykey`**: A `character` vector providing a short name for a specific physical bird listening station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mysrc*' value.
#' - **`mysrc`**: A short `character` vector of the data source type for a station. Used as a KEY value for the '*stations.csv*' database file in conjunction with the '*mykey*' value. *Possible values are:*
#'   - *"pi"*:  A BirdNET-PI station with a data source obtained directly from the on-board SQLite database file. This will require read access to the SQLite database file.
#'   - *"bw"*:  A BirdNET-PI station with a data source downloaded using the GraphQL API code functions in this package.
#'   - *"puc"*: A PUC station with a data source downloaded using the GraphQL API functions in this package.
#' @details
#' **Additional required parameters for '`myparms`'**
#' - **`myid`**: An `integer` that is a unique id number for a specific physical bird listening station.
#'   - For **"puc"** and **"bw"**: When adding a new station a value for this parameter must be entered that is associated with the ID number given to the station by the administrators at Birdweather.com.
#'   The number can be found either in the Birdweather.app on a phone or tablet or online at  [Birdweather.com](https://app.birdweather.com).
#'   - For **"pi"**: This should be set to 0 for a new station, the default; 'stns_add_p()' will provide the next available integer for pi stations starting with '1' for the first "pi" station added.
#'
#'  **Optional parameters for '`myparms`'**
#' - `myroot`:  `character` vector providing the root location for data storage. The default is `Aviary`.
#' - `mystnsf`: The default value is *`"<myroot>/brddat/stations.csv"`*. This can be changed if a different location for storing the 'stations.csv' file is being used.
#'
#' @param mystation A `character` vector providing a full name for the station if it differs from '`myparms$mykey`'. The default is to set the full station name to '`myparms$mykey`'.
#' @param myquery A `boolean` with a default of '`TRUE`'. When the value is '`TRUE`' the function will prompt for permission to create a new '*stations.csv*' file if one doesn't currently exist.
#' A value of '`FALSE`' should only be used when creating examples in the source code.
#'
#' @importFrom utils menu
#' @importFrom withr with_tempdir
#' @importFrom fs dir_tree
#' @returns The newly updated '*stations.csv*' file.
#' @export
#'
#' @seealso
#' - [stns_p()] function for setting a parameter list
#' - [stns_add()] provides the same functionality as this function but uses individual arguments instead of a parameter list.
#'
#' @examples
#'
#' \dontshow{
#' old_wd <- getwd()
#' tmp_dir <- tempfile("example_")
#' dir.create(tmp_dir)
#' setwd(tmp_dir)
#' }
#'##---------------------
#'##---- Add new station when no stations database file exists yet
#'##---------------------
#' myparms<-stns_p(mykey="Trailridge",mysrc="bw",myid=19977)
#' stns_add_p(myparms,mystation="Munn" ,myquery=FALSE)
#' fs::dir_tree()
#'##---------------------
#'##---- Add a second station when stations database file already exists
#'##---------------------
#' myparms<-stns_p(mykey="Munn",mysrc="bw",myid=6886)
#' stns_add_p(myparms,mystation="Munn",myquery=FALSE)
#' fs::dir_tree()
#'##---------------------
#'##---- Show the contents of the resulting stations.csv file
#'##---------------------
#' df <- read.csv("Aviary/brddat/stations.csv")
#' print("Primary data:")
#' print(head(df[,1:11]), row.names = FALSE, right = FALSE)
#' print("Secondary data:")
#' print(head(df[,12:15]), row.names = FALSE, right = FALSE)
#'
#' \dontshow{
#' unlink("Aviary", recursive = TRUE)
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
#'

stns_add_p<-function(myparms,mystation="",myquery=TRUE){
stns_add(myparms$mykey,myparms$mysrc,myparms$myid,mystation=mystation,mystnsf=myparms$mystnsf,root=myparms$myroot,myquery=myquery)
  }
