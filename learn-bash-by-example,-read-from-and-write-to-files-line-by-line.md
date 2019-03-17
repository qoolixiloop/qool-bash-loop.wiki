<h1 align="center"> qool-bash-loop.wiki </h1>
<h2 align="center"> Learn BASH Shell-and-Command-Language from example - how to
read from and write to file line by line </h2>


### 💖 Welcome Dear Friend!  
> You are visiting the qoolixiloop **Bash Wiki**. Please read on, if you like to find out, how you can profit from it.  
> Enjoy!  
> :sparkles:


### ⏳ TL;DR 
> Usually, **Bash** is only one of many programming languages Linux professionals use. Especially, if it is used only from time to time, switching to it again is easy, if one either has an eidetic memory or a good example script at one's fingertips. Please click the button below to see the learning objectives of my example script, presented on this web page.  
>
> <details>
> <summary> 📖  show me the learning objective of this web page </summary>
> ⏳
>
> #### What the script is used for and what can be learned from it
>
> The image below shows the learning objectives, I defined for my example script. Nearly all comments within the script start with a declaration of the form `LO x)`, indicating which learning objective is covered by the comment and by the code below it.  
>
> All images in these sections were made with a Vim Plugin, that sends the code to [Carbon.Now.Sh][50]  
>
> In order to be able to also use the Browser's search functionality, I also added the whole script in text form.  
>
> ![learning objectives][1]
>
> ⏳
> </details>
>


### 📚 The Bash Script
> This section contains my Bash script, which I used to test out the defined learning objectives. After reading this tutorial, you will have a reference, to which you can come back to, whenever you want to know, how you can do work on files **line by line**, use **Regex search patterns** or define your own **file descriptors**.  In case you are especially interested in Regex search and file manipulation commands, you might want to visit my Wiki pages about command-line utilities [SED][903] and [GREP][905] of my [Linux Wiki][902]. They both contain an in-depth section about Regex rules, and how to apply them to the commands.  
>
> #### A) The Content of the Tutorial
>
> <details>
> <summary>📖  A) show me the content of the tutorial </summary>
> 📚
>
> The two images below show the learning objectives and the script, nicely rendered with text highlighting.  
>
> Let us take a closer look at the second image containing the code. From **line 9 to 14**, a Regex pattern has been defined and then applied to the `GREP` command-line-utility, in order to extract parts of the string, given in line 5.  In **line 20**, a new Regex pattern pattern is built, which is later used for the search in the files. Between **line 23 and 32**, the files to read from are defined and between **line 35 and 64**, those to write the results to. The latter ones are meant to replace the former ones, after checking the result, e.g. with the command `$ diff  file_read_from  file_write_to`. Within the lines 23 to 64 one can also see, how to feed strings into an array and how to empty files in the file system. One has to be very careful, when emptying files over the command line. In case one does not have a version control system like Git, which is tracking the files, any application to the wrong files can either not or not so easily be reversed. With Git it is easily done, by just enterering the command `$ git checkout $(git rev-list -n 1 HEAD -- "$filename")^ -- "$filename"` and back are the files, in case it is noticed some time and snapshots later. On **line 72 and 73** two global variables are defined solely for test puposes, in order to show what happens, if one defines a local variable inside a function, with the same name already given to a global one, as done in line 83. Between **line 183 and 186** the result for that test is shown. On **line 180** eventually, the `main()` function is started.  
>
> Now let us see, what the code is doing inside the `main()` function itself. In **line 80**, we start a for loop over the files and in **line 101**, a while loop to read the lines of the currently active file line-by-line into the variable `line`. The `-r` option flag means, backslashes shall be handled as normal text and not as part of a Regex pattern. The `-u` option defines, from which file descripter it should read, namely from file descriptor 3. In **line 96**, the files we are looping through are assigned to the file descriptor 3. This is not the only way, how it can be done. Instead of defining one's own file descriptor, one can also use a redirection, as shown in line 171. Within the while-loop the currently active file is accessed line-by-line. On **line 111**, another `read` command is used to halt the script and ask the user to press the enter key in the shell, which by default is the file descriptor 0. That way, one can check the output in the shell, which is by default the file descriptor 1, and can see, whether the programm is running correctly. Between line **116 and 169**, there are three solutions presented, to process each line. First, in each of the three solutions, a Regex pattern is used to search each line (see the code lines 118, 135/138 and 156). In case a line in the file is found, which meets the Regex pattern, the line is altered and appended to the file, that was defined to write into. If the pattern is not found, the line is directly appended to that file.
>
> That's it! Nothing difficult at all, if one has the right example page bookmarked in one's Web-Browser.  
>
> ![learning objectives][1]
> ![script read from write to files][2]
>
> 📚
> </details>
>
>
> #### B) The whole Script in text form
>
> <details>
> <summary>📖  B) show me the whole script in text form </summary>
> 📚
>
> ```Bash
> #!/bin/bash
> 
> #-----------------------------------------------------------------------------
> # Author: Roland Benz
> # Date: 28.Nov.2018
> #
> # Purpose/Learning Objectives:
> #   LO 1) Show three different ways to read from and write to a file 
> #      line by line. The file to write to, may be temporary and later used
> #      to overwrite the file you read from. Read from and write to the same 
> #      file at the same time works fine with tools like SED -i, which is not
> #      covered here.
> #   LO 2) Show three different ways, on how to use the read-command
> #   LO 3) Show, how to define one's own file descriptors, 
> #         to tell the read-command from which file or input device to read.
> #   LO 4) Show how Bash behaves with global and local variables.
> #   LO 5) Show a simple way, how to define and to call a main() function.
> #   LO 6) How to define and apply a Regex pattern.
> #   LO 7) How to assign strings to an array.
> #   LO 8) How to empty files.
> #   LO 9) How to loop through files and lines in a file.
> #
> # Original Purpose:
> #   Read from and write to a file line by line, in order to find the right 
> #   place to insert a new URL into a list of URL's. This task then should be
> #   applied to many webpage files within a while-loop.
> #   But, I actually implemented another solution with SED, because this task
> #   needed some sort of look ahead mechanism.
> #-----------------------------------------------------------------------------
> 
> # Original Purpose of the script:
> #  this new string should be added to many webpage files
> input_string_url="https://github.com/qoolixiloop/qool-markdown-loop/wiki/add-paypal-button"
> echo "1.) new input string: $input_string_url"
> #-----------------------------------------------------------------------------
> 
> # LO 6) Purpose of these lines:
> #   cut out the XXX part from qool-XXX-loop
> #   grep -o: only print matching part
> pattern_repo="qool-.*-loop"
> search_repo=$(echo "$input_string_url" | grep -o "$pattern_repo" )
> echo "2.) search repo: $search_repo"
> #-----------------------------------------------------------------------------
> 
> # LO 6) Purpose of these lines:
> #   pattern to search for in the webpage file 
> pattern="^\[.*github\.com\/qoolixiloop\/$search_repo\/wiki.*wiki page"
> echo "3.) patter to search: $pattern"
> #-----------------------------------------------------------------------------
> 
> # Purpose of these lines:
> #   assign file list of webpages to read from, put them in an array
> 
> # list of files to read from
> file_r_1="file_r.md"
> file_r_2="file_r.md"
> file_r_3="file_r.md"
> 
> # LO 7) assign to arrays
> arr_file_r=("$file_r_1" "$file_r_2" "$file_r_3")
> #-----------------------------------------------------------------------------
> 
> # Purpose of these lines:
> #   assign file list of webpages to read from, put them in an array
> #   and empty the former content of the files.
> 
> # list of files to write to
> file_w_S1_1="file_w_S1_1.md"
> file_w_S1_2="file_w_S1_2.md"
> file_w_S1_3="file_w_S1_3.md"
> file_w_S2_1="file_w_S2_1.md"
> file_w_S2_2="file_w_S2_2.md"
> file_w_S2_3="file_w_S2_3.md"
> file_w_S3_1="file_w_S3_1.md"
> file_w_S3_2="file_w_S3_2.md"
> file_w_S3_3="file_w_S3_3.md"
> 
> # LO 7) assign files to arrays
> arr_file_w_S1=("$file_w_S1_1" "$file_w_S1_2" "$file_w_S1_3")
> arr_file_w_S2=("$file_w_S2_1" "$file_w_S2_2" "$file_w_S2_3")
> arr_file_w_S3=("$file_w_S3_1" "$file_w_S3_2" "$file_w_S3_3")
> 
> # LO 8) to empty the files
> true > "$file_w_S1_1"
> true > "$file_w_S1_2"
> true > "$file_w_S1_3"
> true > "$file_w_S2_1"
> true > "$file_w_S2_2"
> true > "$file_w_S2_3"
> true > "$file_w_S3_1"
> true > "$file_w_S3_2"
> true > "$file_w_S3_3"
> #-----------------------------------------------------------------------------
> 
> # BASH: WHILE READ LINE: three different solutions 
> # ================================================
> 
> # LO 4) define global variables
> ANSWER1="1" #global variable
> ANSWER2="2" #global variable
> 
> # LO 5) define main function
> main() {
>   
>   file_nr=0
> 
>   # LO 9) loop through files array
>   for file in "${arr_file_r[@]}"; do
> 
>     echo "ANSWER1: $ANSWER1"  # LO 4) first time prints 1 (global variable)
>     local ANSWER1=3  # LO 4) local variable
>     echo "ANSWER1: $ANSWER1"  # LO 4) first time prints 3 (now it is local)
>     #------------------
>     # LO 2) read-command for user interaction
>     echo "give ANSWER1: just press enter" 
>     read -r ANSWER1  # "$ANSWER1" would not work
>     #------------------
>     echo "ANSWER1: $ANSWER1" # LO 4) prints empty character
>     echo "file: $file"
>     echo "file_nr: $file_nr"
>     echo "arr_file_r: ${arr_file_r["$file_nr"]}"
> 
>     # LO 2) create new file descriptor fd=3
>     exec 3<"$file"
> 
>     # LO 9) loop through lines, -r do read backslashes '\' literally
>     # LO 2) -u fd, read from file descriptor fd=3
>     line_nr=0
>     while read -r -u 3 line; do
> 
>       # increment line number counter
>       (( line_nr ++ ))
> 
>       echo "ANSWER2: $ANSWER2" # LO 4) first time prints 2 (global variable) 
>       #-------------------
>       # LO 3) read command for user interaction
>       # LO 2)-u fd, read from file descriptor fd=1
>       echo "give ANSWER2: just press enter"       
>       read -r -u 0 ANSWER2  #"$ANSWER2" wourld not work
>       #-------------------
>       echo "ANSWER2: $ANSWER2" # LO 4) prints empty characters
>       echo "line_nr: $line_nr"
> 
>       # LO 1) ==Solution 1==
>       # LO 6)rhs is a regex; don't surround it with double quotes ""
>       if [[ "$line" =~ $pattern ]]; then
>         # writes to shell
>         echo "1.BashRegex) we are on line nr: $line_nr"
>         echo "2.BashRegex) we are on line: $line"; 
>         # writes to file
>         echo "[123456789]$line" >> "${arr_file_w_S1["$file_nr"]}" 
>       else
>         # writes to shell
>         echo "3.BashRegex) we are on line nr: $line_nr"
>         echo "4.BashRegex) we are on line: $line"; 
>         # writes to file
>         echo "$line" >> "${arr_file_w_S1["$file_nr"]}" 
>       fi
>       echo "arr_file_w_S1: ${arr_file_w_S1["$file_nr"]}" 
> 
>       # LO 1) ==Solution 2==
>       # -E: extended Reges
>       echogrep_found_pattern=$(echo "$line" | grep -E "$pattern")
> 
>       # -n: if string is not empty 
>       if [[ -n "$echogrep_found_pattern"  ]]; then 
>         # writes to shell
>         echo "1.EchoGrep) we are on line nr: $line_nr"
>         echo "2.EchoGrep) we are on line: $line"; 
>         echo "3.EchoGrep) found pattern: ${echogrep_found_pattern}"
>         # writes to file
>         echo "[123456789]$line" >> "${arr_file_w_S2["$file_nr"]}" 
>       else
>         # writes to shell
>         echo "4.EchoGrep) we are on line nr: $line_nr"
>         echo "5.EchoGrep) we are on line: $line"; 
>         # writes to file
>         echo "$line" >> "${arr_file_w_S2["$file_nr"]}" 
>       fi
>       echo "arr_file_w_S2: ${arr_file_w_S2["$file_nr"]}" 
> 
>       # LO 1) ==Solution 3==
>       # $pattern can be put within double quotes for grep
>       if grep -q "$pattern" <<<"$line"; then
>         # writes to shell
>         echo "1.StringToGrep) we are on line nr: $line_nr"
>         echo "2.StringToGrep) we are on line: $line"; 
>         # writes to file
>         echo "[123456789]$line" >> "${arr_file_w_S3["$file_nr"]}" 
>       else
>         # writes to shell
>         echo "3.StringToGrep) we are on line nr: $line_nr"
>         echo "4.StringToGrep) we are on line: $line"; 
>         # writes to file
>         echo "$line" >> "${arr_file_w_S3["$file_nr"]}" 
>       fi
>       echo "arr_file_w_S3: ${arr_file_w_S3["$file_nr"]}" 
> 
>     done #<"$file"   #LO 3) would also work instead of -u 3   
> 
>     # increment file number counter
>     (( file_nr ++ ))
> 
>   done
> }
> 
> # LO 5) call main
> main "$@"
> 
> # LO 4) this variable was NOT overwritten in main()
> echo "End of script: $ANSWER1" # prints 1
> 
> # LO 4) this variable was overwritten in main()
> echo "End of script: $ANSWER2" # prints entered empty character
> ```
>
> 📚
> </details>


### 🌎 Links
> Please click the button below, if you would like to navigate to another page of
this repository.
> <details>
> <summary> 📖 click me to see the links </summary>
> 🌎 
>
> [Bash Code: Scripts to download][401]  
> [Bash Wiki: Home][402]  
> [Bash Wiki: Bash script to learn from example][403]  
> [Bash Wiki: Small Bash Framework and Template][404]  
> [Bash Wiki: Bash Cheat-Sheet][405]  
> [Bash Wiki: Bash Reference-Cards][406]  
>
> 🌎 
> </details>


### 💻 About me
> My name is Roland Benz, I live in Zurich, Switzerland and decided spontaneously to dedicate my time and knowledge to some projects on GitHub. By clicking the button below you will get all the necessary information with respect to hiring and donations.
>
> <details>
> <summary> 📖 please click me ... </summary>
>
> :dizzy:
>
> ##### Hiring and Collaboration
> There is a [personal repository][602] dedicated to hiring and collaboration. If you are located in Switzerland this is the place, where you can find some sort of CV and contact information.
>
> ##### Donations 
> The qoolixiloop repositories will constantly be filled with great content. This service to the general public comes as a huge effort from my side. In case you are a wealthy person or an executive of a big organization, not knowing, where to invest all the money that is pouring in, there is hope on the horizon. Below you will find my lonely and empty bank account, grateful and happy about any kind of attention. 
>
> :dizzy:
>
> <details>
> <summary> 📖 show details for a bank transfer </summary>
>
> :dizzy:
>
> Details for a bank transfer to my account   
> Informations pour un virement bancaire sur mon compte   
> Detalles para una transferencia bancaria a mi cuenta   
> Angaben für eine Überweisungen auf mein Konto   
>
> | :dizzy:                  | Details / Information / Detalles / Angaben  
> | :--------------------------- | :--------------------------------------- |   
> BIC (SWIFT-Code) of my bank | POFICHBEXXX   
> BIC (SWIFT-Code) de ma banque | POFICHBEXXX   
> BIC (SWIFT-Code) de mi banco | POFICHBEXXX 
> BIC (SWIFT-Code) meiner Bank |	POFICHBEXXX   
> :dizzy: | :dizzy: |
> Name/Adresse of my bank |  PostFinance AG, Mingerstrasse 20, 3030 Bern, Switzerland   
> Nom et adresse de ma banque | PostFinance AG, Mingerstrasse 20, 3030 Bern, Suisse   
> Nombre y dirección de mi banco | PostFinance AG, Mingerstrasse 20, 3030 Bern, Suiza  
> Name/Adresse meiner Bank |  PostFinance AG, Mingerstrasse 20, 3030 Bern, Schweiz   
> :dizzy: | :dizzy: |
> My account number (IBAN)   |  CH08 0900 0000 8007 4635 1   
> Mon numéro de compte |  CH08 0900 0000 8007 4635 1   
> Mi número de cuenta |  CH08 9000 0000 8007 4635 1   
> Meine Kontonummer (IBAN)   |  CH08 0900 0000 8007 4635 1   
> :dizzy: | :dizzy: |
> My name and address | Roland Benz, Felsber 2, 8052 Zurich, Switzerland   
> Mon nom et adresse  | Roland Benz, Felsber 2, 8052 Zurich, Suisse   
> Mi nombre y dirección | Roland Benz, Felsberg 2, 8052 Zurich, Suiza   
> Mein Name und Adresse  | Roland Benz, Felsberg 2, 8052 Zürich, Schweiz	 
>
> :dizzy:
> </details>
>
> </details>

<p align="center">
<a href="https://www.paypal.com/cgi-bin/webscr?cmd=_s-xclick&hosted_button_id=ZJSNJNBGL8MVE&source=url" target="_blank">
  <img src="https://www.paypalobjects.com/en_US/CH/i/btn/btn_donateCC_LG.gif"/>
</a>  
</p>

------------------------
qoolixiloop, 27. Nov. 2018  




[//]: # (links only needed for 'qool-tmux-loop.wiki')

[1]: pictures/read_lines_write_lines_los.png
[2]: pictures/read_lines_write_lines_code.png
[50]: https://carbon.now.sh

[//]: # (github.com links of 'Code: README.md' and 'Wiki: Home.md')

[101]: https://github.com/qoolixiloop/qool-helloworld-loop "qool-helloworld-loop"
[102]: https://github.com/qoolixiloop/qool-helloworld-loop/wiki "qool-helloworld-loop.wiki"
[201]: https://github.com/qoolixiloop/qool-angular2-loop "qool-angular2-loop"
[202]: https://github.com/qoolixiloop/qool-angular2-loop/wiki "qool-angular2-loop.wiki"
[301]: https://github.com/qoolixiloop/qool-awk-loop "qool-awk-loop"
[302]: https://github.com/qoolixiloop/qool-awk-loop/wiki "wikiqool-awk-loop.wiki"
[401]: https://github.com/qoolixiloop/qool-bash-loop "qool-bash-loop"
[402]: https://github.com/qoolixiloop/qool-bash-loop/wiki "wikiqool-bash-loop.wiki"
[501]: https://github.com/qoolixiloop/qool-c-loop "qool-c-loop"
[502]: https://github.com/qoolixiloop/qool-c-loop/wiki "qool-c-loop/wiki"
[601]: https://github.com/qoolixiloop/qool-cv-loop "qool-cv-loop"
[602]: https://github.com/qoolixiloop/qool-cv-loop/wiki "qool-cv-loop/wiki"
[701]: https://github.com/qoolixiloop/qool-git-loop "qool-git-loop"
[702]: https://github.com/qoolixiloop/qool-git-loop/wiki "qool-git-loop/wiki"
[801]: https://github.com/qoolixiloop/qool-java-loop "qool-java-loop"
[802]: https://github.com/qoolixiloop/qool-java-loop/wiki "qool-java-loop/wiki"
[901]: https://github.com/qoolixiloop/qool-linux-loop "qool-linux-loop"
[902]: https://github.com/qoolixiloop/qool-linux-loop/wiki "qool-linux-loop/wiki"
[1001]: https://github.com/qoolixiloop/qool-markdown-loop "qool-markdown-loop"
[1002]: https://github.com/qoolixiloop/qool-markdown-loop/wiki "qool-markdown-loop/wiki"
[1101]: https://github.com/qoolixiloop/qool-python-loop "qool-python-loop"
[1102]: https://github.com/qoolixiloop/qool-python-loop/wiki "qool-python-loop/wiki"
[1201]: https://github.com/qoolixiloop/qool-springboot-loop "qool-springboot-loop"
[1202]: https://github.com/qoolixiloop/qool-springboot-loop/wiki "qool-springboot-loop/wiki"
[1301]: https://github.com/qoolixiloop/qool-tmux-loop "qool-tmux-loop"
[1302]: https://github.com/qoolixiloop/qool-tmux-loop/wiki "qool-tmux-loop/wiki"
[1401]: https://github.com/qoolixiloop/qool-vim-loop "qool-vim-loop"
[1402]: https://github.com/qoolixiloop/qool-vim-loop/wiki "qool-vim-loop/wiki"
[1501]: https://github.com/qoolixiloop/qool-.vimrc-loop "qool-.vimrc-loop"
[1502]: https://github.com/qoolixiloop/qool-.vimrc-loop/wiki "qool-.vimrc-loop/wiki"


[//]: # (github.com links of all other 'Wiki: pages.md')

[303]: https://github.com/qoolixiloop/qool-awk-loop/wiki/awk-cheat-sheet
[304]: https://github.com/qoolixiloop/qool-awk-loop/wiki/bash-script-with-awk-to-learn-from-example
[403]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-script-to-learn-from-example
[404]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-script-template
[405]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-scripting-cheatsheet
[406]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-scripting-reference-cards
[703]: https://github.com/qoolixiloop/qool-git-loop/wiki/a-.gitignore-template
[704]: https://github.com/qoolixiloop/qool-git-loop/wiki/commands-and-graphical-representation
[903]: https://github.com/qoolixiloop/qool-linux-loop/wiki/sed-in-a-nutshell
[904]: https://github.com/qoolixiloop/qool-linux-loop/wiki/bash-script-with-sed-to-learn-from-example
[905]: https://github.com/qoolixiloop/qool-linux-loop/wiki/grep-in-a-nutshell
[906]: https://github.com/qoolixiloop/qool-linux-loop/wiki/bash-script-with-grep-to-learn-from-example
[907]: https://github.com/qoolixiloop/qool-linux-loop/wiki/cut-in-a-nutshell
[1003]: https://github.com/qoolixiloop/qool-markdown-loop/wiki/browser-navigation-with-grip-running
[1004]: https://github.com/qoolixiloop/qool-markdown-loop/wiki/add-paypal-button
[1005]: https://github.com/qoolixiloop/qool-markdown-loop/wiki/add-images
[1303]: https://github.com/qoolixiloop/qool-tmux-loop/wiki/pair-programming-with-tmate
[1304]: https://github.com/qoolixiloop/qool-tmux-loop/wiki/tmux-cheat-sheet
[1305]: https://github.com/qoolixiloop/qool-tmux-loop/wiki/tmux-start-up-script
[1503]: https://github.com/qoolixiloop/qool-.vimrc-loop/wiki/My-.vimrc-configruation-file-explained-in-detail


