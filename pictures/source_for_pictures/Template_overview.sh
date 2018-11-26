#!/bin/bash
#shellcheck disable=SC2015

# -----------------------------------------------------------------------------
# Bash Script:  filename.sh
# Framework:    my template
# Syntax check: shellcheck
# Autor:        Roland Benz
# Date:         26.Nov.2018
# -----------------------------------------------------------------------------

#doc_begin---------------------------------------------------------------------
# -----------------------------------------------------------------------------
# TODO: here is the place where you put the framework related functions
#         1.) version():          to print version info 
#         2.) doc():              to print documentation info
#         3.) ihelp()             to print available tasks and options
#         4.) generate_doc()      to automatically parse the script with AWK
#         5.) get_options():      to parse your script options
#         6.) ask_user():         to navigate with user interaction
#         7.) script_sourced_executed(): debug info
# -----------------------------------------------------------------------------
#doc_end-----------------------------------------------------------------------

version() { }

doc() { }

generate_doc() { }

ihelp() { }

get_options() { }

ask_user() { }

script_sourced_or_executed() { }


# ** SOURCED FILES **
# -----------------------------------------------------------------------------

#doc_begin---------------------------------------------------------------------
# -----------------------------------------------------------------------------
# TODO: This is the place where to put your: 
#
#       1.) shell variables (have global scope in script and functions)
#           (define all other variables within functions with scope "local")
#
#       2.) function definitions (API)
#           load_file_vars():         generate filesystem related global vars
#           check_filelist():         check the file list
#           check_dirlist():          check the directory list
#doc_end-----------------------------------------------------------------------

# ** GLOBAL VARIABLES **
# -----------------------------------------------------------------------------


# ** FUNCTIONS **
# -----------------------------------------------------------------------------


load_file_vars() { }

check_filelist(){ }

check_dirlist() { }

sed_in_files_md() { }

sed_append_url() { }

sed_search_replace() { }

git_diff_head_dirlist() { }

git_status_dirlist() { }

git_add_dirlist() { }

git_commit_dirlist(){ }

git_push_dirlist(){ }

git_all_steps_dirlist() { }


function main() {

  case "$START_AT_TASK" in
    Task_1_checkpath|t1_checkpath|1_checkpath)
      ;&
  
    Task_2_home_md|t2_home_md|2_home_md)
      ;&

    Task_2_readme_md|t2_readme_md|2_readme_md)
      ;&
 
    Task_3_git_repos|t3_git_repos|3_gr)
      ;&

    Task_3_git_diff_head|t3_git_diff_head|3_gdh)
      ;&
 
    Task_3_git_status|t3_git_status|3_gs)
      ;&
       
    Task_3_git_add|t3_git_add|3_ga)
      ;&
 
    Task_3_git_commit|t3_git_commit|3_gc)
      ;&
       
    Task_3_git_push|t3_git_push|3_gp)
      ;;
       
    Task_4_git_all_steps|t4_git_all_steps|4_gall)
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


# in case unset works you are somewhere you shouldn't be
unset BASH_SOURCE 2>/dev/null

# call main only if script is exectuted and not if it is sourced
test ".$0" != ".${BASH_SOURCE[0]}" || main "$@"

# exit if last command failed
if [[ $? == 1 ]]; then exit 1; fi

# only exit if not sourced 
# otherwise it would also stops execution of calling script
test ".$0" != ".${BASH_SOURCE[0]}" || exit 0
# -----------------------------------------------------------------------------
