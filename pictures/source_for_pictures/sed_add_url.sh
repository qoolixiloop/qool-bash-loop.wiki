
sed_append_url() {
   
  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # sed_append_url(): For Task II: 
  # Purpose: 
  #   It adds a new Wiki URL reference to the list, which is at the end 
  #   of the input file. Within this list the right place for the reference is
  #   found and the new Wiki URL inserted.
  #   For now, I use it for all my README.md and Home.md GitHub pages.  
  # Arguments:
  #   $1:   filename of the file to change:
  #   $2:   a temporary file $filetmp used for SED to avoid the SED -i option
  #   $3:   the new URL to append
  # ---------------------------------------------------------------------------

  # INPUT arguments
  local file="$1"
  local filetmp="$2"
  local appendurl="$3"

  # PATTERN: define line number range to apply SED pattern search
  # this pattern searches for the comment entries, they must be there.
  local pat_commentline_1
  local pat_commentline_2
  pat_commentline_1="\[\/\/\]: # .*'Code: README.*Home" 
  pat_commentline_2="\[\/\/\]: # .*all other 'Wiki"

  # SED: find pattern and return its line number
  # now we now in which line the two comments are
  local linenum_commentline_1
  local linenum_commentline_2
  linenum_commentline_1=$(sed -E -n\
    "/$pat_commentline_1/{=;}" "$file")
  linenum_commentline_2=$(sed -E -n\
    "/$pat_commentline_2/{=;}" "$file")
  
  # RANGE: create a SED search range.
  # now we have something like sed_range=(267,\$) twice.
  local sed_range1
  local sed_range2
  sed_range1="$linenum_commentline_1,\$"
  sed_range2="$linenum_commentline_2,\$"
  
  # PATTERN: define repositories name pattern
  # all repository names have this pattern
  local pat_repos="qool-.*-loop"

  # GREP: extract qool-XXX-loop from string
  # -o: only print matching part
  local repo_name
  repo_name=$(echo "$appendurl" | grep -E -o "$pat_repos" )
  
  # PATTERN: to search for references that already might be there
  # all URL references follow this pattern
  local pat_url_ref
  pat_url_ref="^\[.*github\.com\/qoolixiloop\/$repo_name\/wiki"

  # SED: now we search in range $sed_range1 with that pattern and 
  #      print all matching lines into a variable.
  # -n do not print buffer, /p print
  local list_repo_url_refs
  list_repo_url_refs=$(sed -E -n "$sed_range1{/$pat_url_ref/p}" "$file")
  
  # SED: now we search in range $sed_range1 with that pattern and 
  #      print all line numbers of all matching lines into variable
  # -n do not print buffer, /{=;} output only line numbers
  local linenum_repo_url_refs
  linenum_repo_url_refs=$(sed -E -n "$sed_range1{/$pat_url_ref/{=;}}" \
    "$file")
  
  # ALTERNATIVE: now we check for all the cases 1.) to 4.) described in the
  #       function description. 
  # This condition must always be true. 
  if [[ -n "$list_repo_url_refs"  ]]; then 
  
    # ALTERNATIVE: check if URL already exist for that repo
    #       if yes return to calling function
    
    # READARRAY: transform newline separated string into an array
    local arr_repo_url_refs
    readarray -t arr_repo_url_refs <<<"$list_repo_url_refs"
    #declare -p arr_repo_url_refs;

    # LOOP: loop through all URL references of repo
    local repo_url_ref
    for repo_url_ref in "${arr_repo_url_refs[@]}"; do
      
      echo "repo_url_ref: $repo_url_ref"
      local pat_repo_url_ref
      local repo_url
      pat_repo_url_ref="https://\S*"
      repo_url=$(echo "$repo_url_ref" | grep -E -o "$pat_repo_url_ref" )
      
      if [[ "$repo_url" == "$appendurl"  ]]; then
        echo $'===\nURL already exists\n==='
        return 1
      fi 
    
    done

    # ALTERNATIVE: $appendurl does not yet exist
    #       search for highest entry for this repo

    # TAIL: extract highest line number
    local linenum_max_repo_url_ref
    linenum_max_repo_url_ref=$(echo "${linenum_repo_url_refs}" | sort -n | tail -1)
    echo "linenum_max_repo_url_ref: $linenum_max_repo_url_ref"

    # SED: extract line with that line number
    # -n do not print buffer, N,p print line
    local max_repo_url_ref
    max_repo_url_ref=$(sed -E -n "${linenum_max_repo_url_ref}p" "$file")

    #PATTERN: url reference and url reference number
    local pat_url_ref
    local pat_url_ref_nr
    pat_url_ref='\[[0-9]{3,4}]:'
    pat_url_ref_nr='[0-9]{3,4}'
    
    # GREP: extract the URL reference number of that line, using GREP -o
    num_max_repo_url_ref=$(echo "$max_repo_url_ref" | grep -E -o "$pat_url_ref"\
      | grep -E -o "$pat_url_ref_nr")

    # ARITHMETIC: construct the new reference [1234]: http://...
    local num_new_repo_url_ref
    num_new_repo_url_ref=$(( num_max_repo_url_ref + 1 ))
    local new_repo_url_ref
    new_repo_url_ref="[$num_new_repo_url_ref]: $appendurl"

    # CUT SUBSTRING: ${string_varible: pos_from : length_to_the_right}
    #      cut out a substring
    local num_last_digit
    num_last_digit=${num_max_repo_url_ref: -1 : 1}

    # ALTERNATIVE: find out if last digit of num_max_repo_url_ref is a 2
    # CODE REMOVED FOR THIS IMAGE

    # ALTERNATIVE: $num_max_repo_url_ref is greater than 2
    #       that means it has additional Wiki pages
    #       just jump to that line number and append $new_repo_url_ref

    if (( "$num_last_digit" > 2 )); then 
      
      # SED: command $a $text to $file at line $N
      # write to $filetmp and move that file to $file (overwrite)
      # to avoid inline editing by writing into $filetmp
      local N="$linenum_max_repo_url_ref"
      local cmd="a"
      local text="$new_repo_url_ref"
      local cmd="${N}${cmd} $text"
      sed -E "$cmd" "$file" >  "$filetmp"

    fi
    
    #DIFF: show differences before and after
    diff "$file" "$filetmp"
    
    #MV: move/ overwrite $file with $filetmp
    mv "$filetmp" "$file"

  # ALTERNATIVE: $list_repo_url_refs is empty
  else
    echo "no matches found. something went wrong."
  fi
  
  # return status of the last statement executed
  return 

}
