
generate_doc() { # called by the functions doc() and ihelp()
 
  #doc_begin-------------------------------------------------------------------
  # ---------------------------------------------------------------------------
  # generate_doc(): this is a parser
  #
  # purpose:
  #  1.) Used to generate all the function descriptions for the doc option.
  #  2.) Used to generate the descriptions for the help option. 
  #
  # How it is called:
  #  It prints the descriptions when the script is called with the 
  #  following command line option:
  #    --doc   # this calls the function doc() which then calls this
  #              function.
  #    --help  # this calls the function ihelp() which then calls this
  #              function.
  #
  # How it works:
  #  The code in this function parses through this whole script and prints
  #  each text, for which it finds the two markers doc._begin and doc._end
  #  for the doc() and the two markers help._begin and help._end for the help()
  #  (on a side note: the dot in (help._ instead of help_) is necessary so that 
  #  the line above and below is not printed by this function)
  #
  # TODO: set the markers "doc._begin", "doc._end", "help._begin", "help._end"
  #       for each text you would like to have printed
  # ---------------------------------------------------------------------------
  #doc_end---------------------------------------------------------------------
 
  # line 1: awk call
  # line 2-6: feed arguments into awk code
  # line 7: single quotes to start AWK program
  # line 8-15: BEGIN block, to do those tasks before the file is read
  # line 16-17: filters applied on every line in the files 
  #             (these take only bash variables or match() must be used.)
  # line 18-24: BODY block, to do those tasks for every line in the file
  # line 25-27: END block, to do those task after the file is read
  # line 28: single quote to end the AWK program
  #          and the file name, to which to apply the AWK program
  # Remarks: 1. bash variable as well as command line variables can be 
  #             fed into AWK. 
  #          2. use a backslash at the end of each line for the options in
  #             line 2-6
  #          3. within a string use the backslash for special characters
  #          4. try to make one statement per line and end it with a
  #             semicolon. Backslash to cut a statement into two lines 
  #             works, but bash sytax check might complain.

  date="11.Nov.2018"
  commandLineOption="$1"
  docType="$2"
  awk \
    -v arg1="\t# Docu: \t automatically generated" \
    -v arg2="${BASH_SOURCE[0]}" \
    -v arg3="\t# Author: \t Roland Benz" \
    -v arg4="$date" \
    -v arg5="$commandLineOption" \
    '
      BEGIN {
        ORS="\n";
        print ("\n\t\t#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\n");
        print ("\t" arg1 "\n\t" "\t# Script: \t " arg2 "\n");
        print ("\t\t# Command line option: \t " arg5 "\n\t");
        print ("\t" arg3 "\n\t" "\t# Date: \t " arg4 "\n");
        print ("\n\t\t#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\n");
      };
      /'"$docType"'_begin/{doc=1;doc_b=1;doc_e=0;next;};
      /'"$docType"'_end/{doc=0;doc_b=0;doc_e=1;next};
      {
        if (doc_b==1) {print ("..")};
        if (doc==1) {print (NR-1 "\t"  $0)};
        if (doc_e==1) {print ("..")};
        doc_b=0;
        doc_e=0;
      };
      END {
      print ("\n" "end of script." "\n");
      };
    ' "${BASH_SOURCE[0]}"

  # returns the status of the last command
  return

}
# -----------------------------------------------------------------------------
