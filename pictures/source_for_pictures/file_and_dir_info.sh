
load_file_vars() {

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # load_file_vars(): For Task I
  # Purpose:
  #   prints filesystem information in order to visually check:
  #     => to make sure you apply the script to the right direcory 
  # Arguments:
  #   $1: directory the script must be and run (just to take no risks)
  #     => qoolixiloopAgithub/ (that's my local directory)
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  echo "--------------------------------------------------------------"
  # running script: extract filename and path information
  fullpath_with_scriptname=$(realpath "${BASH_SOURCE[0]}")
  echo; echo "--$LINENO \
    fullpath_with_scriptname: $fullpath_with_scriptname"

  relativepath_no_scriptname=$(dirname "${BASH_SOURCE[0]}")
  echo "--$LINENO \
    relativepath_no_scriptname: $relativepath_no_scriptname"

  fullpath_no_scriptname=${fullpath_with_scriptname%/*}
  echo "--$LINENO \
    fullpath_no_scriptname: $fullpath_no_scriptname"

  # cd into the script directory (just to be sure)
  cd "$fullpath_no_scriptname" || return
  echo "--$LINENO \
    pwd: $(pwd)"
  
  scriptname=$(basename "${BASH_SOURCE[0]}")
  scriptname_=${fullpath_with_scriptname##*/}
  echo "--$LINENO \
    scriptname: $scriptname"
  echo "--$LINENO \
    scriptname: $scriptname_"

  parent_directory=${fullpath_no_scriptname##*/}
  echo "--$LINENO \
    parent_directory: $parent_directory"
  echo "--------------------------------------------------------------"

  # make main() know, if script is running in the wrong directory
  if [[ $parent_directory != "$1" ]]; then
    
    # return 1 to indicate that the script shall terminate
    return 1
  
  fi
  
  # return status of the last statement executed
  return

}
# -----------------------------------------------------------------------------


check_filelist(){

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # check_filelist(): For Task II and Task III: 
  # Purpose:
  #   makes a list of all files to which you will apply your script
  #   check the output before you move on
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  # create a file list with all Home.md files
  local filelist="$1"
  echo; echo "--$LINENO filelist: $filelist"; echo

  # loop through list and print the file infos
  for file in $filelist; do
  
    # if $file exists (-e) go on
    # otherwise continue with next file in $filelist
    [ -e "$file" ] || continue

    # print file infos
    echo "--$LINENO this file (relative path): $file"
    fname=$(basename "$file")
    echo "--$LINENO has the name: $fname"
    fdir=$(dirname "$file")
    echo "--$LINENO and is in the directory: $fdir"

  done
  
  # return status of the last statement executed
  return

}
# -----------------------------------------------------------------------------


check_dirlist() {

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # check_dirlist(): For Task IV: 
  # Purpose: 
  #   makes a list of all directories to which you will apply your script
  #   check the output before you move on
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  #create a file list with all the directories 
  local dirlist="$1"
  local pwd_script="$2"
  echo "--------------------------------------------------------------"
  echo; echo "--$LINENO dirlist: $dirlist"; echo
  echo "--------------------------------------------------------------"

  # loop through list and print the directory infos
  for directory in $dirlist; do

    # if $directory exists (-e) go on
    # otherwise continue with next directory in $dirlist
    [ -e "$directory" ] || continue

    # print directory infos
    echo "--------------------------------------------------------------"
    echo "--$LINENO this directory (relative path): $directory"
    echo "--$LINENO pwd: $(pwd)"
    echo "--$LINENO pwd_script: $pwd_script"
    echo "--$LINENO ls directory: $(ls "$directory")"
    echo "--------------------------------------------------------------"

  done

  # return status of the last statement executed
  return

}
# -----------------------------------------------------------------------------
