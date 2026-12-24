#' Save one month of data
#'
#' @inheritParams sql_dwn
#' @inheritParams stns_add_p
#'
#' @returns myparms with downloaded data attached
#' @export
#'
#' @examples
#' x =3
#' y=12
#'
dtcts_mo_sv<-function(myparms,mydbfile=""){
  dtcts_mo(myparms,mydbfile="") ->myparms
  dtcts_arch(myparms)
}
