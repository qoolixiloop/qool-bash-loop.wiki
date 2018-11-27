
get_options() { # this function is called from main()

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # get_options(): Command line option parser
  #
  # purpose:
  #   after starting this scipt this function will be called in main() 
  #   it reads your command line string, parses the options
  #   and acts as defined in the code below.
  #
  # options parsed:
  #   the code below recoginizes:
  #     -v and --version :        to print version info (ex. for function call)
  #     --doc:                    to print doc info (ex. for function call)
  #     --help:                   to print help info (ex. for function call)
  #     --verbose and --debug:    to print debug info (ex. for function call)
  #     -t and --task             to start script at a particular task
  #     -o and --output-file      to set the outputfile (ex. for global variable)
  #     -o= and --output-file=    to set the outputfile (ex. for global variable)
  #                               (not implemented, just here as examples)
  #
  # TODO: adapt the function for your own script options
  #       only make an extra shift when an option takes a value (--option value)
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  # unset the varibles (in case they are loaded from somewhere)
  unset OUTPUTFILE
  unset DEBUG
  unset START_AT_TASK

  # As long as there is at least one more argument, keep looping
  # -gt is used if string ($#) shall be interpreted as integer (num of
  # arguments)
  while [[ $# -gt 0 ]]; do

    # check the command line arguments string passed as "$@"
    key="$1"
    case "$key" in

        # This is a flag type option. Will catch either -v or --version
      -v|--version)
  
        # call function to print version info
        version
  
        # return 1 to indicate that the script shall terminate
        return 1
  
      ;;
  
        # Also a flag type option. Will catch --help
      --help)
  
        # call function to print help info
        ihelp "$1"
  
        # return 1 to indicate that the script shall terminate
        return 1
  
      ;;
        # Also a flag type option. Will catch --doc
      --doc)
  
        # call function to print doc info
        doc "$1"
  
        # return 1 to indicate that the script shall terminate
        return 1
  
      ;;
  
        # Also a flag type option. Will catch --verbose or --debug
      --verbose|--debug)
  
        # Set global variable DEBUG to 'y' 
        DEBUG='y'
  
      ;;
  
        # This is an arg value type option.
        # Will catch '-t value' or '--task value'
      -t|--task)
  
        # Set global variable START_AT_TASK by shifting first
        # global variable is used in function main()
        # as a CASE condition to call the right task
        shift # past the key and to the value
        START_AT_TASK="$1"; echo "$START_AT_TASK"
  
      ;;
  
        # This is an arg value type option.
        # Will catch -c value or --cmd value
      -c|--cmd)
  
        # Set global variable TASK_2_COMMAND by shifting first
        # global variable is used in function sed_in_files_md()
        # as a CASE condition to call the right function
        shift # past the key and to the value
        TASK_2_COMMAND="$1"; echo "$TASK_2_COMMAND"
  
      ;;
  
        # This is an 'arg value' type option.
        # Will catch -o value or --output-file value
        # (not used, just here as an example)
     -o|--output-file)
  
        # Set the global variable OUTPUTFILE by shifting first
        shift # past the key and to the value
        OUTPUTFILE="$1"
  
      ;;
  
        # This is an 'arg=value' type option. 
        # Will catch -o=value or --output-file=value
        # (not used, just here as an example)
      -o=*|--output-file=*)
  
        # No need to shift here since the value is part of the same string
        OUTPUTFILE="${key#*=}"
  
      ;;
  
        # If nothing else matches, get in here
      *)
        echo "Unknown option '$key'"
  
        # return 1 to indicate that the script shall terminate
        return 1
  
      ;;

    esac

    # Shift after checking all the cases to get the next option
    shift

  done

  return

}
# -----------------------------------------------------------------------------
