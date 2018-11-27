
function main() {

 
  # ---------------------------------------------------------------------------
  # Framework related tasks
  # ---------------------------------------------------------------------------
  
  if ! get_options "$@"; then exit 1; fi
  [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}: \
        $?", "$*", "$OUTPUTFILE", $DEBUG  || true


  case "$START_AT_TASK" in
  
    #doc_begin_main----------Task_2_home_md------------------------------------
    # -------------------------------------------------------------------------
    # Task_2_home_md:
    #  apply sed to all Home.md files  
    # -------------------------------------------------------------------------
    #doc_end_main--------------------------------------------------------------
    Task_2_home_md|t2_home_md|2_home_md)
      
      # a.) list of all Home.md files to which you will apply your script
      local filelist_Home_md="./*-loop.wiki/Home.md"
      if ! check_filelist "$filelist_Home_md"; then
        echo "exit: $LINENO"; exit 1
      fi

      # user interaction: 
      # if the function returns 1, do exit function with return 1
      # if user answer a, c, b, t act accordingly
      # answer is passed as a reference not a value! $answer won't work out
      local answer="the answer will be stored here"
      echo "--------------------------------------------------------------"
      echo "would you like to go on?"
      if ! ask_user 'Task_2_home_md' "$LINENO" answer; then
        echo "exit: $LINENO"; exit 1 
      fi
      if [[ "$answer" == "a" ]]; then echo "OK, go to task"
      elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
      elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
      elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
      else echo "$LINENO : something went wrong"
      fi
      echo "--------------------------------------------------------------"
      
      # b.) give in the two variables TODO:
      #shellcheck disable=2153
      local rng="$RANGE"
      #shellcheck disable=2153
      local pat="$PATTERN"
      #shellcheck disable=2153
      local searchpat="$SEARCH"
      #shellcheck disable=2153
      local repl="$REPLACE"
      #shellcheck disable=2153
      local opt="$OPTIONS"
      #shellcheck disable=2153
      local sep="$SEPARATOR"
      #shellcheck disable=2153
      local appurl="$APPENDURL"
      echo "--$LINENO range: $rng";
      echo "--$LINENO pattern: $pat";
      echo "--$LINENO search: $searchpat";
      echo "--$LINENO replace: $repl";
      echo "--$LINENO options: $opt";
      echo "--$LINENO separator: $sep";
      echo "--$LINENO appendurl: $appurl";

      # c.) apply sed to filelist_Home_md 
      #     for each file change the diff will be printed
      #     after every diff there is a user interaction
      local dirbak_Home_md=./bak_Home_md/
      if ! sed_in_files_md "$filelist_Home_md" "$dirbak_Home_md" \
        "$rng" "$pat" "$searchpat" "$repl" "$opt" "$sep" \
        "$appurl"; then
        echo "exit: $LINENO"; exit 1 
      fi


      # and l eave (;;)  or  move on (;&)
      ;;

      
    #doc_begin_main----------Task_4_git_all_steps------------------------------
    # -------------------------------------------------------------------------
    # Task_4_git_all_steps: 
    #   apply git status, git add ., git commit, git push to all repos
    # -------------------------------------------------------------------------
    #doc_end_main--------------------------------------------------------------
    Task_4_git_all_steps|t4_git_all_steps|4_gall)
    
      # list of all directories to which you will apply your script
      local pwd_script
      pwd_script="$(pwd)"
      local directorylist="./*-loop*/"
      
      # all steps, only one loop for each repository
      local timestamp
      timestamp="$(date)"
      echo "$timestamp"
      if !  git_all_steps_dirlist "$directorylist" "$pwd_script" \
        "batch run at $timestamp"; then
        echo "exit: $LINENO"; exit 1; fi

      # Return with code 0
      return 0

      # and leave (;;)  or  move on (;&)
      ;;
    *)
      # Code 
      echo; echo "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<" 
      echo ">>> run with option: --task Task_{valid task name}"
      echo ">>> to get list run with option: --help"
      echo "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<"; echo
      ;;
  esac
}
# -----------------------------------------------------------------------------
