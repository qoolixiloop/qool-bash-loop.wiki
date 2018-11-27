#!/bin/bash
#shellcheck disable=SC2015

# -----------------------------------------------------------------------------
# Bash Script:  filename.sh
# Framework:    my template
# Syntax check: shellcheck
# Author:       Roland Benz
# Date:         27.Nov.2018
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

ihelp() { }

generate_doc() { }

get_options() { }

ask_user() { }

script_sourced_or_executed() { }


#doc_begin---------------------------------------------------------------------
# -----------------------------------------------------------------------------
# TODO: This is the place where to put your: 
#       
#       1.) sourced and executed modules/scripts  
#
#       2.) shell variables (have global scope in script and functions)
#           (define all other variables within functions with scope "local")
#
#       3.) function definitions (API)
#           load_file_vars():         generate filesystem related global vars
#           check_filelist():         check the file list
#           check_dirlist():          check the directory list
#           sed_in_files_md():        make substituion
#           git_status_dirlist():     apply git status to directory list
#           git_add_dirlist():        apply git add . to directory list
#           git_commit_dirlist():     apply git commit to directory list
#           git_push_dirlist():       apply git push to directory list
#           git_all_steps_dirlist():  apply all git steps
#           main():                   main function
# -----------------------------------------------------------------------------
#doc_end-----------------------------------------------------------------------

# ** SOURCED FILES **
# -----------------------------------------------------------------------------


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

  # ---------------------------------------------------------------------------
  # Framework related tasks
  #
  # Purpose:
  #   get_options(): parses the command line sting 
  #                  reads passed option arguments and takes defined action:
  #                   - prints doc, help or version info, if script is executed
  #                     with ---doc, --help or --version options and exits.
  #                   - prints debug info if script is run with --debug option
  #                 $@: passes the command line arguments to the function
  #
  # TODO: adapt the function get_options() to your use case.
  # ---------------------------------------------------------------------------
 
  if ! get_options "$@"; then exit 1; fi
  
  
  #doc_begin_main; help_begin--------------------------------------------------
  # ---------------------------------------------------------------------------
  # main(): user related tasks
  #
  #   Here is the place where you build your script:
  #
  #   Every instrustruction, command or function is started here.
  #   No code outside this function should be running automatically.
  #   This also means, that when this script is source by another script,
  #   no code from this script is executed or sourced automatically.
  #  
  # TODO: create your own tasks, 
  #       try to outsource repetitive tasks into functions.
  #
  # Purpose:
  #  Task_1_checkpath:     load file system variables, to check them.
  #  Task_2_home_md:       apply sed to all Home.md files.
  #  Task_2_readme_md:     apply sed to all README.md files.
  #  Task_3_git_repos:     show all repos.
  #  Task_3_git_diff_head  show diffs between working directory and last commit
  #  Task_3_git_status:    apply git status to all repos.
  #  Task_3_git_add:       apply git add . to all repos.
  #  Task_3_git_commit:    apply git commit to all repos.
  #  Task_3_git_push:      apply git push to all repos.
  #  Task_4_git_all_steps: the same as Task_3_... but only one loop per repo.
  #
  # ---------------------------------------------------------------------------
  #doc_end_main; help_end------------------------------------------------------

  case "$START_AT_TASK" in
    Task_1_checkpath)
      ;&
  
    Task_2_home_md)
      ;&

    Task_2_readme_md)
      ;&
 
    Task_3_git_repos)
      ;&

    Task_3_git_diff_head)
      ;&
 
    Task_3_git_status)
      ;&
       
    Task_3_git_add)
      ;&
 
    Task_3_git_commit)
      ;&
       
    Task_3_git_push)
      ;;
       
    Task_4_git_all_steps)
      ;;
    *)
      echo; echo "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<" 
      echo ">>> run with option: --task Task_{valid task name}"
      echo ">>> to get a list, run with option: --help"
      echo "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<"; echo
      ;;
  esac
}
# -----------------------------------------------------------------------------


#doc_begin---------------------------------------------------------------------
# -----------------------------------------------------------------------------
# Here is some boilerplate code
#
# Python style:
#      run main() if this script is executed but not if it is sourced
# -----------------------------------------------------------------------------
#doc_end------------------------------------------------------------------------

# call main only if script is exectuted and not if it is sourced
test ".$0" != ".${BASH_SOURCE[0]}" || main "$@"
# -----------------------------------------------------------------------------
