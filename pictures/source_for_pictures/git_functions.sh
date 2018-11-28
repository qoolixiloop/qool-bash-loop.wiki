
git_all_steps_dirlist() {
 
  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # git_all_steps_dirlist(): For Task IV
  # Purpose:
  #   apply git status, add, commit, push to one repository after another,
  #     for all your directories. It uses the shell function
  #     $ git status
  #     $ git add .
  #     $ git commit --reedit-message=HEAD   # OR
  #     $ git commit -m "some default message"
  #     $ git push
  #
  # From git commit --help
  #   --reuse-message=<commit>
  #     Take an existing commit object, and reuse the log message and the authorship 
  #     information (including the timestamp) when creating the commit.
  #   --reedit-message=<commit>
  #     Like --reuse-message but editor is invoked, so that the user can further
  #     edit the commit message.
  #
  # Arguments:
  #   $1:   list of all directories to apply the job
  #   $2:   parent path of all direcories, where this script is.
  #   $3:   default message to commit
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  # input arguments
  local dirlist="$1"
  local pwd_script="$2"
  local message="$3"

  # loop through directory list
  for directory in $dirlist; do
    
    # 1.) move to local script path, or if it fails
    # return 1 to indicate that the script shall terminate
    if ! cd "$pwd_script"; then
      echo "couldn't cd to pwd_script"; return 1
    fi

    # 2.) if $directory exists (-e) go on
    # otherwise continue with next directory in $dirlist
    if ! [ -e "$directory" ]; then
      echo "dir doesn't exist, go to next"; continue
    fi

    # 3.) move to local repository, or if it fails
    # return 1 to indicate that the script shall terminate
    if ! cd "$directory"; then
      echo "couldn' change directory"; return 1
    fi

    # user interaction: 
    # if the function returns 1, do exit function with return 1
    # if user answer a, c, b, t act accordingly
    # answer is passed as a reference not a value! $answer won't work out
    local answer="the answer will be stored here"
    echo "--------------------------------------------------------------"
    echo ">> Q: apply git status to repository: $directory ?"
    if ! ask_user 'git_status' "$LINENO" answer; then
      echo "exit: $LINENO"; return 1
    fi
    if [[ "$answer" == "a" ]]; then echo ">> Ok, apply to this repo"
    elif [[ "$answer" == "c" ]]; then echo ">> cont. with next repo"; continue
    elif [[ "$answer" == "b" ]]; then echo ">> break this loop"; break
    elif [[ "$answer" == "t" ]]; then echo ">> terminate function"; return 1
    else echo "$LINENO : something went wrong"
    fi
    echo "--------------------------------------------------------------"
    
    # show git status
    /usr/bin/git status
    
    # user interaction: 
    #  
    # removed, same as above lines 57 to 73


    # apply git add .
    /usr/bin/git add .
    
    # user interaction: 
    #
    # removed, same as above lines 57 to 73

    # apply git commit
    /usr/bin/git commit -m "$message"
    
    # user interaction: 
    #
    # removed, same as above lines 57 to 73

    # apply git push
    /usr/bin/git push

  done
  
  # return status of the last statement executed
  return
  
}
# -----------------------------------------------------------------------------
