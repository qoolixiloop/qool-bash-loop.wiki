
sed_in_files_md() {

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # sed_in_files_md(): For Task II and Task III
  # Purpose:
  #   1) I use it to loop through all README.md and Home.md files
  #      make a backup of each file and call one of two funcions:
  #   2) If the function sed_wrapper() is called in a loop, each file will
  #      be edited by SED. Available SED commands are delete, append, insert,
  #      print line, print line numbers, or substitute with respect to  one 
  #      or more filters applied.
  #   3) If the function sed_append_url() is called, a new GitHub Wiki 
  #      page URL referece is appended to all Home.md and README.md files.
  # Arguments:
  #   $1    file; the input file to read from; will be overwritten by $2
  #   $2    backup directory for all your files
  #   $3    commandLineOptions; SED Options; see "$ sed --help";
  #                           -E is hard coded here 
  #                           e.g. use -n with command 'p' or command '='
  #   $4    separator"; use it, if your strings contain many "/"
  #   $5    addressRange; either "N_from,M_to" or "M"
  #   $6    regexPattern; either "/reg_from/,/reg_to/" or "/reg/"
  #   $7    commandOptions "for a,i:'TEXT' to add; for s: 'g' or '' "
  #   $8    substituteSearch; reg
  #   $9    substituteReplace; text
  #   ${10} new wiki page url to append
  #  
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  echo "entering sed_in_files_md()"

  # INPUT: arguments
  local filelist="$1"
  local dirbak="$2"
  local commandLineOptions="$3"
  local separator="$4"
  local addressRange="$5"
  local regexRange="$6"
  local commandOptions="$7"
  local substituteSearch="${8}"
  local substituteReplace="${9}"
  local appendurl="${10}"

  #CHECK: number of arguments
  if [[ "$#" -ne 10 ]]; then
    echo "ERROR: number of arguments: $#; but should be 10"
    return
  fi
  echo "number of arguments: $#"

  # temporary file: used for sed, and then moved
  # (if for some reason it still exists, 
  #  it will be deleted at the end of the function)
  local filetmp="/tmp/out.tmp.$$"

  # you may come across a line like the following. Ignore it.
  #   if [ ! -d "$dirbak" ]; then mkdir -p "$dirbak" || :; fi
  # the -p flag is doing all that already: it checks whether
  # the directory exists, if not creates it with all its parent
  # directories. If it exists it does not complain, just goes on.
  mkdir -p "$dirbak"

  # loop through the file list
  for file in $filelist; do

    # if $file is a file (-f) and (&&) readable (-r)
    # do not use depreciated "-a" for and use (&&)
    if [ -f "$file" ] && [ -r "$file" ]; then

      # user interaction: 
      # 
      # 
      # removed, same as in other functions 

      # make a new name with $file: it is a relative path incl. file name. 
      # cut the string three times to get "formerParentFolder_fileName"
      local newfilename_intermediate_step="${file%/*}_${file##*/}"
      local newfilename=${newfilename_intermediate_step##*/}

      # make a backup copy of $file into $dirbak before anything else.
      # $file is a relative path with filename.
      # the $newfilename string we have just created.
      # if $newfilename already exists  in the filesystem, 
      # make a backup filename.~1~/~2~/... (--backup=t)
      /bin/cp --backup=t "$file" "$dirbak/$newfilename"
      echo "--------------------------------------------------------------"
      echo "--$LINENO made copy: $newfilename"
      echo "          (and a backup if the file already existed)"
      echo "--------------------------------------------------------------"
      
      # the value assigned to command line option -c or -cmd
      # is assigned to global variable $TASK_2_COMMAND
      case "$TASK_2_COMMAND" in 
        a|i|d|=|p|s)
          echo "sed_in_files_md() case: sed_wrapper; a,i,d,=,p,s"
          if ! sed_wrapper "$file" "$filetmp" \
            "$commandLineOptions" "$separator" "$addressRange" "$regexRange" \
            "$TASK_2_COMMAND" "$commandOptions" \
            "$substituteSearch" "$substituteReplace"; then
            /bin/rm -v -i $filetmp || true
            echo "exit: $LINENO"; return 1; 
          fi
          ;;
        a_url)
          echo "sed_in_files_md() case: sed_append_url(); a_url"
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

      echo "--------------------------------------------------------------"
      echo "--$LINENO checked file: $file"
      echo "          (if you see no diff, no changes were made)";echo
      echo "--------------------------------------------------------------"

      # print substitutions with diff
      echo "--------------------------------------------------------------"
      diff --color "$file" "$dirbak/$newfilename"
      echo "--------------------------------------------------------------"

      # else if $file is not a file or not readable
    else
      echo "Error: cannot read $file"
    fi

  done

  # delete temporary file if it not exists (||) then  move on (true)
  /bin/rm -v -i $filetmp || true

  # return status of the last statement executed
  echo "leaving sed_in_files_md()"
  return 

}
# -----------------------------------------------------------------------------
