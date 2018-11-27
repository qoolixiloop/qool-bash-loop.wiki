
ask_user() {

  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # ask_user(): For user interaction
  #
  # Purpose:
  #   Ask user whether he wants to:
  #     Apply the task:           go to next line and apply the task
  #     Return function:          calls the return statement
  #     Continue loop with next:  go directly to next file or repo  
  #     Break:                    leave the loop
  #
  # Arguments:
  #     $1:       name of the next code block (will be printed)
  #     $2:       line number of the code that called this function
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------

  # assign input output variable to local variable
  local __in_out="$3"

  # print line number and name of the next code block
  echo; echo "line number: $2"  
  echo "message: $1" 

  # print instructions
  echo "apply (a), cont. with next in loop (c), break loop (b), terminate (t)?"

  # wait for, read and store user input into
  local ANSWER

  # check users answer and act as explained in the function discription
  # endless loop until a, b, c, or t are entered
  while true; do
    read -r ANSWER
    case "$ANSWER" in
      a) echo "you entered: a"
        #return C Style with eval
        if [[ "$__in_out" ]]; then
          #shellcheck disable=2086
          eval $__in_out='a'
        else
          echo "you forgot to pass in an output argument"
          return 1
        fi
        return
        ;;
      c) echo "you entered: c"
        #return C Style with eval
        if [[ "$__in_out" ]]; then
          #shellcheck disable=2086
          eval $__in_out='c'
        else
          echo "you forgot to pass in an output argument"
          return 1
        fi
        return
        ;;
      b) echo "you entered: b"
        #return C Style with eval
        if [[ "$__in_out" ]]; then
          #shellcheck disable=2086
          eval $__in_out='b'
        else
          echo "you forgot to pass in an output argument"
          return 1
        fi
        return
        ;;
      t) echo "you entered: t"
        #return C Style with eval
        if [[ "$__in_out" ]]; then
          #shellcheck disable=2086
          eval $__in_out='t'
        else
          echo "you forgot to pass in an output argument"
          return 1
        fi
        return
        ;;
      *) echo \
        "apply (a), cont with next in loop (c), break loop (b), terminate (t)?"
        ;;
    esac
  done

  # this line should never be reached
  # return 1 to indicate that the script shall terminate
  return 1

}
