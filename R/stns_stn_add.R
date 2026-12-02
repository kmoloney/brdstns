
#' Add station to stations' database using parameter list as argument
#'
#' A station is added to stations' database using parameter list as argument.  Parameters must include a KEY values 'myparms$stnkey'
#'
#'
#' @param myparms Parameter list containing information to interact with data from a specific physical bird listening station.  See help for '[stns_p()]' for information on the contents of the parameter list.
#'
#' **Required parameters:**
#' - *'mystnkey'*: Character. Short name for the physical bird listening to act as a key for database searches.
#' - *'mysrc'*: Character. Two letter code for source type of data to obtain for the station. *Possible values are:*
#'   - **"puc"**: Data from a PUC device obtained by download using the GraphQL API functions in this package.
#'   - **"pi"**:  Data from a BirdNET-PI station obtained from its on-board SQLite database file by using the SQLite functions in this package. In this case a prompt will ask the user to open a SQlite database file to obtain data.
#'   - **"bw"**:  Data from a BirdNET-PI station obtained by download using the GraphQL API code functions in this package.
#' - *'myid'*: Number. The unique ID number for a specific physical bird listening station.
#'   - **For "puc" and "bw"**: When adding a new station a value for this parameter must be entered that is associated with the ID number given to the station by the administrators at Birdweather.com.
#'   The number can be found either in the Birdweather.app on a phone or tablet or online at  [Birdweather.com](https://app.birdweather.com).
#'   - **For "pi"**: This should be set to 0 for a new station, the default; 'stns_add_p()' will provide the next available integer for pi stations starting with '1' for the first "pi" station added.
#'
#'  **Optional parameters:**
#' - *'myroot'*: The default value is *"Aviary"*.  This can be changed if a different root location for data output is being used.
#' - *'mystnsf'*: The default value is *'myroot'"/brddat/stations.csv"*. This can be changed if a different location for storing the 'stations.csv' file is being used.
#'
#' @param myStation Full name for station if differs from *myparms$mystnkey*
#' @param myquery allows setting of example flag
#'
#' @importFrom utils menu
#' @importFrom withr with_tempdir
#' @importFrom fs dir_tree
#' @returns Parameter list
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
#' myparms<-stns_p(mystnkey="Trailridge",mysrc="bw",myid=19977)
#' stns_add_p(myparms,myStation="Munn",myquery=FALSE)
#' fs::dir_tree()
#'##---------------------
#'##---- Add a second station when stations database file already exists
#'##---------------------
#' myparms<-stns_p(mystnkey="brdbrain",mysrc="bw",myid=6886)
#' stns_add_p(myparms,myStation="brdbrain",myquery=FALSE)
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
#' setwd(old_wd)
#' unlink(tmp_dir, recursive = TRUE)
#' }
#'

stns_add_p<-function(myparms,myStation="",myquery=TRUE){
stns_add(myparms$mystnkey,myparms$mysrc,myparms$myid,mystation=myStation,stnsf=myparms$mystnsf,root=myparms$myroot,myquery=myquery)
  }



#' Add station to stations' database using individual arguments
#'
#' @param myid ID obtained from birdweather.com if the source is "puc" or "bw". An id number will be added automatically for a "pi" station.
#' @param mysrc station type for data, i.e., "puc", "bw" or "pi"
#' @param mykey station key which is used to pull the full station name from the "stations.csv" file. Usually station name or shortened station name. See 'stn_station_p()' for details.
#' @param mystation Full name of station. Default is ' *mystation*="" ' which sets full name of station to *mykey*
#' @param stnsf Path to file holding listening station information. Setting this changes the path from the default file path. See 'stns_p()' for more information
#' @param root Root directory for saving data, default is 'Aviary' and should be kept in most cases.
#' @param myquery allows setting of example flag
#'
#'
#'
#' @returns
#' @export
#'
#' @examples
#'\dontshow{.old_wd <- setwd(tempdir())}
#' mystns=system.file("extdata/stations.csv", package = "brdstns")
#' stns_add(mykey="Cedar",mysrc="puc",myid=3471,stnsf=mystns)
#' \dontshow{setwd(.old_wd)}
#'
stns_add<-function(mykey,mysrc,myid=0,mystation="",stnsf="",root="",myquery=TRUE){
 newOK=TRUE
 newDB=FALSE
##-------
##-- check to see if station already exists in database
##-------
 if(stns_db_chk(stnsf=stnsf)){ ### NOTE: need to add checks for NAME when pi and bw overlap if updating pi
   if(stns_stnkey_chk(mykey,stnsf=stnsf) & stns_id_chk(myid,stnsf=stnsf) ){
     newOK=FALSE
     print("Station KEY and SRC combination already exists in database")
     }
 }
 if(!stns_src_chk(mysrc)) newOK=FALSE
 if(!newOK)return(0)
 ##-------
 ##-- create new station entries
 ##-------
  if(mysrc=="puc" || mysrc=="bw") {
   gql_stn_add(mykey,mysrc,myid,mystation,stnsf=stnsf)->newstation
    if(!is.data.frame(newstation)){
      cat(paste0('Warning: Station with an id of "', myid, '" is not a "puc" or "bw" station.\n'))
      cat(paste0("Warning: Station not saved.\n"))
      return(0)
      }
 }
  if(mysrc=="pi"){
    sql_stn_add(mykey,mysrc,myid,mystation,stnsf=stnsf)->newstation
  }
 ##-------
 ##-- add new stations to stations.csv database
 ##-------
 mydbp=stns_fp(stnsf=stnsf,root)
 if(!stns_db_chk(stnsf=stnsf)){
     choice <- if (myquery) {
       menu(c("Yes", "No"), title = paste("Create new stations.csv file at: ",stns_fp(stnsf=stnsf),"?",sep=""))
     } else {
       choice<- 1L # Default choice for non-interactive mode
         }



     #  menu(c("Yes", "No"), title = paste("Create new stations.csv file at: ",stns_fp(stnsf=stnsf),"?",sep=""))
   if(choice==1){
     newDB=TRUE
     mypath=sub("/stations.csv","",stnsf)
     dir.create(mypath, recursive = TRUE, showWarnings = TRUE)
     }
   if(choice==2){
     return(0)
   }
   dfdummy=stns_dfdummy()
   utils::write.csv(dfdummy[0,],stnsf, row.names = FALSE)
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

