
version() { # this function is called from get_options()

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # version(): prints version information
  # purpose: 
  #   -v or --version: running script with these options will print the info
  #
  # TODO: write version info into the heredoc, which is the part 
  #       between the EOF markers. Do not indent the last EOF!
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  # Everything between the two EOF's will be printed 
  cat << ____EOF
    Author:  Roland Benz
    Version: 1.0.0
    Date:    27. Nov.2018
____EOF

  # return 1 to indicate that the script shall terminate
  return 1

}
# -----------------------------------------------------------------------------


doc() { #this function is called from get_options()

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # doc(): prints script information
  # purpose:
  #   --doc: running script with this options will print the doc info
  # 
  # TODO: write about the overall purpose into the heredoc, which is the part
  #       between the EOF markers. Do not indent the last EOF!
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------
 
  # Everything between the two EOF's will be printed 
  cat <<____EOF
    
    # =========================================================================
    # I use this script for the GitHub repositories:
    #  - I can apply the same substitution on all md files with sed.
    #      For each file a backup copy is made and 
    #      the changes made are printed by applying the diff command.
    #  - I can apply git commands on all repositories.
    #  - I can start the script for different tasks 
    #      depending on the command line options.
    #  - I can print a list of tasks with --help (or --doc) option
    #  - After each step there is a user interaction, which asks
    #      whether to continue, skip or to stop the script.
    # =========================================================================
____EOF

  # print function descriptions
  # in the right variable you see bash style to cut the string stored in $1 
  generate_doc "$1" "${1##*-}"
  
  # return 1 to indicate that the script shall terminate
  return 1

}
# -----------------------------------------------------------------------------


ihelp() { # this function is called from get_options()

  #============================================================================
  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # ihelp(): prints script information
  #          (you will see all the available tasks, this scrip can run)
  # purpose:
  #   --help: running script with this options will print the help info
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------
  [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:doc()" 
  # ---------------------------------------------------------------------------
  #============================================================================
  
  # print function descriptions.
  # in the right variable you see bash style to cut the string stored in $1 
  generate_doc "$1" "${1##*-}"

  # return 1 to indicate that the script shall terminate
  return 1

}
# -----------------------------------------------------------------------------
