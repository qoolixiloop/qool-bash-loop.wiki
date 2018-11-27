
sed_search_replace() {
   
  #============================================================================
  #doc_begin; help_begin-------------------------------------------------------
  # ---------------------------------------------------------------------------
  # sed_search_replace(): For Task II: 
  # Purpose:
  #   see above 
  # ---------------------------------------------------------------------------
  #doc_end; help_end-----------------------------------------------------------

  echo "entering sed_append_url()"

  local file="$1"
  local filetmp="$2"
  local range="$3"
  local pattern="$4"
  local search="$5"
  local replace="$6"
  local option="$7"
  local sep="$8"

  local cmd
  # Input: all variables
  if [[ -n "$range" ]] && [[ -n "$pattern" ]] && [[ -n "$search" ]] \
    && [[ -n "$replace" ]] && [[ -n "$option"  ]]; then

    if [[ -n "$sep"  ]]; then
      cmd="${range}{s${sep}${pattern}${sep}${search}${sep}${replace}${sep}{$option}}"
    else
      cmd="$range{s/$pattern/$search/$replace/{$option}}"
    fi

    echo "cmd: $cmd"

  # Input: no options
  elif [[ -n "$range" ]] && [[ -n "$pattern" ]] \
    && [[ -n "$search" ]] && [[ -n "$replace" ]]; then

    if [[ -n "$sep"  ]]; then
      cmd="$range{s${sep}${pattern}${sep}${search}${sep}${replace}${sep}g}"
    else
      cmd="$range{s/$pattern/$search/$replace/g}"
    fi

    echo "cmd: $cmd"

  # Input no pattern, no options
  elif [[ -n "$range" ]] && [[ -n "$search" ]] && [[ -n "$replace" ]]; then
  
    if [[ -n "$sep"  ]]; then
      cmd="$range{s${sep}${search}${sep}${replace}${sep}g}"
    else
      cmd="$range{s/$search/$replace/g}"
    fi
  
    echo "cmd: $cmd"

  # Input no range, no options
  elif [[ -n "$pattern" ]] && [[ -n "$search" ]] && [[ -n "$replace" ]]; then

  if [[ -n "$sep"  ]]; then
    cmd="s${sep}${pattern}${sep}${search}${sep}${replace}${sep}g"
  else
    cmd="s/$pattern/$search/$replace/g"
  fi

  echo "cmd: $cmd"

  # Input just search, replace
  elif [[ -n "$search" ]] && [[ -n "$replace" ]]; then
    
    if [[ -n "$sep"  ]]; then
      cmd="s${sep}${search}${sep}${replace}${sep}g"
    else
      cmd="s/$search/$replace/g"
    fi
    
    echo "cmd: $cmd"

  else

    echo "something went wrong"
    return 1

  fi

  # user interaction: 
  #
  # removed, same as lines 

  # apply sed substitution to $file to whole line (g)
  # avoid inline editing by writing into $filetmp
  sed -E "$cmd" "$file" > "$filetmp"
  
  #DIFF: show differences before and after
  diff "$file" "$filetmp"

  #MV: move/ overwrite $file with $filetmp
  mv "$filetmp" "$file"

}
# -----------------------------------------------------------------------------
