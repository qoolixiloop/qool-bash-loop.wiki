
sed_in_files_md() {

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # sed_in_files_md(): For Task II and Task III
  # Purpose:
  #   1.)  make a backup of all files you pass to the function
  #   2.a) make substitutions on all files you pass to the function
  #   2.b) append new GitHub Wiki page URL to all Home.md and README.md
  # Arguments:
  #   $1: sed file list with all the files to apply your substitutions
  #   $2: backup directory for all your files
  #   S3: range (from line to line) to apply sed
  #   S4: pattern (first filter)
  #   $5: sed searchpattern (only lines which passed $4)
  #   $6: sed replacement
  #   $7: sed options
  #   $8: sed separator
  #   how it works:  range sep pattern sep search sep replace sep options
  #   $9: new wiki page url to append
  #  
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  # input arguments
  local filelist="$1"
  local dirbak="$2"  #backup folder
  local range="$3"
  local pattern="$4"
  local search="$5"
  local replace="$6"
  local options="$7"
  local sep="$8"
  local appendurl="$9"


  # temporary file: used for sed, and then moved
  # (if for some reason it still exists, 
  #  it will be deleted at the end of the function)
  local filetmp="/tmp/out.tmp.$$"

  # the -p flag checks whether the directory exists, 
  # if not creates it with all its parent
  # directories. If it exists it does not complain, just goes on.
  mkdir -p "$dirbak"

  # loop through the file list
  for file in $filelist; do

    # if $file is a file (-f) and (&&) readable (-r)
    # do not use depreciated "-a" for and use (&&)
    if [ -f "$file" ] && [ -r "$file" ]; then

      # user interaction: 
      #
      # removed, same as in other functions

      # make a new name with $file: it is a relative path incl. file name. 
      # cut the string three times to get "formerParentFolder_fileName"
      local newfilename_intermediate_step="${file%/*}_${file##*/}"
      local newfilename=${newfilename_intermediate_step##*/}

      # make a backup copy of $file into $dirbak before anything else.
      /bin/cp --backup=t "$file" "$dirbak/$newfilename"
      
      # the value assigned to command line option -c or -cmd
      # is assigned to global variable $TASK_2_COMMAND
      case "$TASK_2_COMMAND" in 
        sr)
          echo "sed_in_files_md() case: sr"
          if ! sed_search_replace "$file" "$filetmp" \
            "$range" "$pattern" "$search" "$replace" "$options" "$sep"; then
            /bin/rm -v -i $filetmp || true
            echo "exit: $LINENO"; return 1; 
          fi
          ;;
        a_url)
          echo "sed_in_files_md() case: a_url"
          if ! sed_append_url "$file" "$filetmp" "$appendurl"; then
            /bin/rm -v -i $filetmp || true
            echo "exit: $LINENO"; return 1; 
          fi
          ;;
        *)
          echo "sed_in_files_md() case: command not available"
          return 1
          ;;
      esac    

      # print substitutions with diff
      echo "--------------------------------------------------------------"
      diff "$file" "$dirbak/$newfilename"
      echo "--------------------------------------------------------------"


      # else if $file is not a file or not readable
    else
      echo "Error: cannot read $file"
    fi

  done

  # delete temporary file if it not exists (||) then  move on (true)
  /bin/rm -v -i $filetmp || true

  # return status of the last statement executed
  return 

}
# -----------------------------------------------------------------------------

