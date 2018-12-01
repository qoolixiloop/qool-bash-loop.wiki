
sed_wrapper() {

  #doc_begin; help_begin-------------------------------------------------------
  # ---------------------------------------------------------------------------
  # sed_wrapper(): For Task II: 
  # Purpose: 
  #   A wrapper with predefined SED strings.
  #   Serves as a reminder of the syntax for the different SED Commands
  #
  # Arguments:
  #  There are a lot of input arguments, and they must all be passed at the 
  #  right position, for the function to work. Not used arguments are passed
  #  as an own separate empty string "". Because I only use the function
  #  programmatically, this is rather an advantage than a disadvantage.
  #   $1: file; the input file to read from; will be overwritten by $2
  #   $2  filetmp; the output file to write to; overwrites $1
  #   $3  commandLineOptions; SED Options; see "$ sed --help";
  #                           -E is hard coded here 
  #                           e.g. use -n with command 'p' or command '='
  #   $4  separator"; use it, if your strings contain many "/"
  #   $5  addressRange; either "N_from,M_to" or "M"
  #   $6  regexPattern; either "/reg_from/,/reg_to/" or "/reg/"
  #   $7  command; one of "a, i, d, p, =, s" (see "$ man sed" for a list)
  #   $8  commandOptions "for a,i:'TEXT' to add; for s: 'g' or '' "
  #   ${9} substituteSearch; reg
  #   ${10} substituteReplace; text
  # ---------------------------------------------------------------------------
  #doc_end; help_end-----------------------------------------------------------

  echo "entering sed_wrapper()"

  # INPUT: arguments
  local file="$1"
  local filetmp="$2"
  local commandLineOptions="$3"
  local separator="$4"
  local addressRange="$5"
  local regexRange="$6"
  local command="$7"
  local commandOptions="$8"
  local substituteSearch="${9}"
  local substituteReplace="${10}"

  # sedScript: holds the instructions applied to each line of the file 
  local sedScript 

  #CHECK: number of arguments
  if [[ "$#" -ne 10 ]]; then
    echo "ERROR: number of arguments: $#; but should be 10"
    return
  fi
  echo "number of arguments: $#"

  #EMPTY: empty the file to write to 
  if [[ -n "$filetmp" ]]; then 
    true > "$filetmp"
  fi

  # Depending on the command used, the SedScript can have different forms:
  #   [addressRange] {command  [commandOptions]; command [commandOptions]; ...}
  #   [regexRange] {command [commandOptions]; command [commandOptions]; ...}
  
  # apply default separator, if argument is empty
  if [[ -z "$separator" ]]; then
    sep="/"
  else
    sep="$separator"
  fi

  case "$command" in
    a)
      echo "command: a"
      if [[ -n "$addressRange" ]]; then
        sedScript="${addressRange}a $commandOptions"
      elif [[ -n "$regexRange" ]]; then
        sedScript="${regexRange}a $commandOptions"
      else
        echo "wrong application of command a"
      fi
      ;;
    i)
      echo "command: i"
      if [[ -n "$addressRange" ]]; then
        sedScript="${addressRange}i $commandOptions"
      elif [[ -n "$regexRange" ]]; then
        sedScript="${regexRange}i $commandOptions"
      else
        echo "wrong application of command i"
      fi
      ;;
    d)
      echo "command: d"
      if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
        sedScript="${addressRange}{${regexRange}d}"
      elif [[ -n "$addressRange" ]]; then
        sedScript="${addressRange}d $commandOptions"
      elif [[ -n "$regexRange" ]]; then
        sedScript="${regexRange}d $commandOptions"
      else
        echo "wrong application of command d"
      fi
      ;;
    =)
      echo "command: ="
      if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
        sedScript="${addressRange}{${regexRange}=}"
      elif [[ -n "$addressRange" ]]; then
        sedScript="${addressRange}= $commandOptions"
      elif [[ -n "$regexRange" ]]; then
        sedScript="${regexRange}= $commandOptions"
      else
        echo "wrong application of command ="
      fi
      ;;
    p)
      echo "command: p"
      if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
        sedScript="${addressRange}{${regexRange}p}"
      elif [[ -n "$addressRange" ]]; then
        sedScript="${addressRange}p $commandOptions"
      elif [[ -n "$regexRange" ]]; then
        sedScript="${regexRange}p $commandOptions"
      else
        echo "wrong application of command p"
      fi
      ;;
    s)
      echo "command: s"
      if [[ -n "$substituteSearch" ]] && [[ -n "$substituteReplace" ]]; then
        if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
          sedScript="${addressRange}{${regexRange}\
            s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
            ${commandOptions}}"
        elif [[ -n "$addressRange" ]]; then
          sedScript="${addressRange}\
            {s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
              ${commandOptions}}"
        elif [[ -n "$regexRange" ]]; then
          sedScript="${regexRange}\
            {s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
              ${commandOptions}}"
        else
          sedScript="\
            {s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
              ${commandOptions}}"
        fi
      else
        echo "wrong application of command s"
        echo "substituteSearch: $substituteSearch\ 
          substituteReplace: $substituteReplace"
      fi
      ;;
  esac
  
  echo "sedScript: $sedScript"

  # user interaction: 
  # if the function returns 1, do exit function with return 1
  # if user answer a, c, b, t act accordingly
  # answer is passed as a reference not a value! $answer won't work out
  local answer="the answer will be stored here"
  echo "--------------------------------------------------------------"
  echo $'>>> do you want to apply to file (a) or shell (c,b) or terminate (t)?'
  if ! ask_user 'next_sed' "$LINENO" answer; then
    echo "exit: $LINENO"; return 1; 
  fi
  case "$answer" in
    t)
      echo "t: terminate function" 
      return 1
      ;;
    a)
      echo "a: apply to this file"
      
      local o
      if [[ -n "$commandLineOptions" ]]; then
        echo "sed_1"
        o=$(sed -E "$commandLineOptions" -e "$sedScript" <"$file" >"$filetmp") 
      else
        echo "sed_2"
        o=$(sed -E -e "$sedScript" <"$file" >"$filetmp")
      fi
      
      #SED OUTPUT
      echo "$o"
        
      #DIFF: show differences before and after
      diff -u --color "$file" "$filetmp"

      # Do never apply to .md files with command p or =
      if [[ "$command" == "p" ]] || [[ "$command" == "=" ]]; then
          echo "print commands 'p' and '=' shall never affect my '.md' files"
          echo "leaving sed_wrapper() and move on to next file"

      else
        
        #SED OUTPUT
        echo "$o"
        
        #DIFF: show differences before and after
        diff -u --color "$file" "$filetmp"

        # user interaction: 
        # if the function returns 1, do exit function with return 1
        # if user answer a, c, b, t act accordingly
        # answer is passed as a reference not a value! $answer won't work out
        local answer="the answer will be stored here"
        echo "--------------------------------------------------------------"
        echo $'>>> change file (a), skip (b,c,t)'
        if ! ask_user 'mv  filetmp to file?' "$LINENO" answer; then
          echo "exit: $LINENO"; return 1; 
        fi
        if [[ $answer == "a" ]]; then 
          #MV: move/ overwrite $file with $filetmp
          mv "$filetmp" "$file"
        else
          echo "changes not applied to file"
        fi
      fi
      ;;
    b|c)
      echo "b,c: just output to shell"
      if [[ -n "$commandLineOptions" ]]; then
        echo "sed_3"
        sed -E "$commandLineOptions" -e "$sedScript" <"$file" 
      else
        echo "sed_4"
        sed -E -e "$sedScript" <"$file"
      fi
      ;;
    *)
      echo "sth. went wrong, leave sed_wrapper() and move on to next file"
      ;;
  esac

}
# -----------------------------------------------------------------------------
