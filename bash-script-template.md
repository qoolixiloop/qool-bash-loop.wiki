<h1 align="center"> qool-bash-loop.wiki </h1>
<h2 align="center"> Simple and Stable 'BASH' Shell-and-Command-Language Framework with Template </h2>


### 💖 Welcome Dear Friend!  
> You are visiting the qoolixiloop **Bash Wiki**. Please read on, if you like to find out, how you can profit from it.  
> Enjoy!  
> :sparkles:


### ⏳ TL;DR 
> Usually, Bash is only one of many programming languages Linux professionals use. Especially, if only used from time to time, switching to it again is easy, if one either has an eidetic memory or a simple and stable **Framework with Template** at one's fingertips. For all those not like BBT's Sheldon Cooper, this Wiki page might be a real game changer.  
>
> <details>
> <summary> 📖  show more about the content of this site </summary>
> ⏳
>
> #### Why should one use a simple Bash Framework with Template 
>
> <details>
> <summary> 📖  show me the reason for this approach </summary>
> ⏳
>
> A simple framework with template simply means, that one follows some **predefined rules**, when writing one's software and the template probably already contains some useful **helper functions**. Some might think, that following no rules at all, may be better, than following some set of complicated or even useless rules. There is no argument against that notion, which is why I use a set of simple rules, which I found to be useful in other languages like Python, Java, C or VBA and also like to have in my Bash scripts. I used this template to write the script, which helps me to build the GitHub repositories, by automating my communiation with **Git and GigHub** as well as by automating those changes, which affect many webpages, with the help of a SED wrapper function. There is also an [extensive tutorial][403] dedicated to this script. It's code as well as the code for this template can be [downloaded here][401].  
>
> **Some of the main points are:** the script shall have a **predefined structure**, there is a place for template- or helper functions, a place to source other scripts, and one to write one's own user defined functions for the tasks and objectives the script shall fulfill. Everything is **well commented** and optimally, it also has a `--help` option to inform about how to call the different tasks, the script can perform. There shall be **no loose code**, everything is packed into functions and there is a **`main()`** function, to call these functions sequentially. **Local variables** are  preferred. Global variables are only used, if absolutey necessary and all shall be declared at the same place. If necessary one can use global variables, that are passed to the script, when starting it from the command line. But inside the `main()` function, they are assigned to local variables. Whenever a function needs variables from outside, they are passed to it as **input arguments**. If one needs a return value from a function, one preferably passes an **argument as a reference** to the function, and the function overwrites the memory of the corresponding object. The only code, which is executed outsid of a function is the `main()` function itself. But similar to Python, there is **Boilerplate code** in place, which ensures that the `main()` function is only called, when the script is executed from command line, and not if it is sourced.  
>
> The next section [The Bash Template][51] follows these rules and additionally provides many useful helper- or template function, which I termed **framework functions**.  
>
> ⏳
> </details>
>
> #### Why it makes sense using a huge Bash script 
>
> <details>
> <summary> 📖  show me the reason for a one big script </summary>
> ⏳
>
> A general problem when learning a language, e.g. with YouTube videos, is that one is suddenly drawn into the details and **the big pitcure** fades away. This is mainly the reason, why I wanted a **simple framework** containing a **main() function**, that is called, when the script is executed, and which is used to call all the functions, that are defined in the same script. That's nothing new, most languages are naturally designed to do it that way. What is less known, is that **like in Python**, a simple two liner is enough to make that also work in Bash scripts.  
>
> The main problem with **huge scripts** though, is that they are not easy to scroll. An effective solution to that, and with the nice side effect of always having the big picture back with one keystroke, is to use **folding**. Folding allows to switch between the different levels of detail and it is also the way, I am going to present the text and code on my web pages. At one click the big picture is shown and with another click one digs deeper into the details.  
> ⏳
> </details>
>
> #### How the code is presented to work as a reference
>
> <details>
> <summary> 📖  show me the website's main objective </summary>
> ⏳
>
> The main objective is to present Bash code in such a way, that it naturally becomes your personal first choice to visit this page, when a specific question arises, about how to do things, you probably already struggled once in the past. For that reason, I decided to use **nicely highlighted pictures of my Bash code**, to make it easy to read. And because code is usually not easy to read, there is a lot of **help text**, describing what the script, its functions and the used language constructs do. To allow you to use the **Browser's search function**, the whole code is also available here, in its original text form.  
> ⏳
> </details>
>
> ⏳
>
> </details>


### 📚 The Bash Template
> This section contains my Bash Template, which I use for bigger tasks like building my Markdown webpages on GitHub. I made nice images of most parts of my code and added a lot of explanations. There is also a button which opens the whole code in text form. It allows to make a text search with the Browser's search function.  
>
> ### A) The Content of the Tutorial
>
> <details>
> <summary>📖  A) tell me more about the content of the tutorial </summary>
> 📚
>
> The first subsection, **Framework Overview**, may be quite challenging. It contains lots and lots of useful information, which is also applicable for many other programming languages.  
>
> The second subsection, **Framework Functions**, is rather easy to understand
> and especially the parts about processing the command-line-options and parsing the script for help- and doc-information is very useful and instructive.  
>
> And finally, there is also a section below, which contains **the whole code in text form**.  
>
> All images in these sections were made with a Vim Plugin that sends the code to [Carbon.Now.Sh][50]  
> 📚
> </details>
>
> ### B) The Tutorial
>
> <details>
> <summary>📖  please click here to open the tutorial </summary>
> 📚
>
> #### B.I) Framework Overview 
> <details>
> <summary>📖  show me the framework overview text and image </summary>
> 📚
>
> The framework is divided into four parts. The **first part** consitsts of framework related functions, which are some kind of helper functions to provide basic functionalities for many scripts. The **second part** consists of sourced scripts, global variables and user related functions, which are very specific for each script and provide those functionalities, the script is intended for. The **third part** consists of the `main()` function. The different tasks, the script can be started with, are placed here, within mutually exclusive predicates of a `case statement`. You will see in a minute what that means. All the specific task related functions are called here, whereas built-in shell commands are usually not directly called here, but put into wrapper functions within the first two parts. The **fourth part** consists of boilerplate code, which transforms Bash into a language similar to Python, because this code line starts the `main()` function only, if the script is executed directly and not if it is sourced by another script.  
>  
> Now, this is a **very important** paragraph, because it explains what happens, when a script is called from command line, i.e. the data and control flow through a script. To illustrate this, I added below a small part from the `main()` function of the script I use to build the webpages on Github. Lets assume we want to execute the task, which shows the Git status of all repositories with the command `./thisScript --task Task_3_git_status`. The shell reads **line 1** and sees the so called shebang containing Bash, and starts the Bash interpreter. The Bash interpreter now reads line by line, it ignores empty lines and comments and sees the function definitions between **line 25 and 37** which it reads from the harddisk into memory. Then it reaches **line 65 to 69** and if there were other scripts to source or global variables, it would load them into memory. Then it reads the **lines 70 to 197**, sees the function definitions, and loads them into memory, until it reaches **line 198**. Up to now, nothing has been executed, and the Bash interpreter now checks on that line, whether the script is not sourced by another script, but run from command line and only in that case, it starts the main function with the command `main "$@"`. Because of the "$@", it passes all the command line arguments to it. Now, the execution of main starts at **line 99**. The Bash interpreter then reaches **line 115** and sees the framework function `get_options "$@"`, jumps to **line 33** and passes all command line arguments to the function. Inside `get_options()` the command line arguments `--task` and `Task_3_git_status` are check against some logic, which will be discussed in the next section and sets the global variable `START_AT_TASK` equal to `Task_3_git_status`. After that the Bash interpreter jumps back to **line 115** and goes on, until it reaches **line 147**. The case statement now checks what value was assigned to the global variable `START_AT_TASK`, sees `Task_3_git_status` and jumps to **line 163**. Between **line 163 and 164** there is, which we will see later, some code to load the repository names, ask the the user whether he wants to apply the task to the next repository and then jumps to **line 88** and executes the function `git_status_dirlist "$all_repos"`. Inside the function there is some user interaction and the function `git status repository` is called in a loop for all repositories. When finished the Bash interpreter jumps to **line 164** and moves on in the same manner until it sees a `;;` or the user tells it to stop. At that point the Bash interpreter jumps to **line 199** and leaves the script.  
>  
> That's it! The next section discusses the framework related functions. You are going to learn, how AWK can be used to create and make a `--help` or `--doc` option work and I am going to show you, how options from command line calls can be extracted and used to change global variables as well as to change the control flow in a way, we have just seen in the last paragraph.  
>
> ![Bash script overview][1]
>
> 📚
> </details>
>
> #### B.II) The Framework Functions
>
> <details>
> <summary>📖  show me the framework functions </summary>
> 📚
> 
> ##### B.II.1) Command-Line-Options extraction and processing
> <details>
> <summary>📖  show me the command line options function </summary>
> 📚
>
> To be able to extract command line argument efficiently, we need four ingredients. **First**, the array `$@`, which was passed to the function and is holding all the command line arguments. **Second**, `$1`, which is a reference to the first array element and as well as a `shift` operator, when called, shifts the next array element into `$1`. **Third**, a while loop, which loops through all the array elements, with `$#` Bash's way of making the number of array elements available to us. **Fourth**, a case statement, with mutually exclusive predicates. These predicates are your option flags, like --doc, --help, or --task.  
> 
> That's it! Now, please take a look at the function below and you will suddenly notice, how easy this is with Bash.  
>
> ![get options function][2]
>
> 📚
> </details>
>
> ##### B.II.2) Version-, Doc- and Help Functions
>
> <details>
> <summary>📖  show me the functions for help-, doc-, and version infos </summary>
> 📚
>
> In the image below, you can see my three functions, which I use to print information on the sceen. The function `version()` contains a heredoc string, in which I put some text. The next two functions `doc()` and `ihelp()` just remove the two hyphens `--` from the option string and pass the strings `--doc` `doc` or `--help` `help` to the document parser. If you struggle to understand `${1##*-}` please press your Ctrl-key and click this link: [bash scripting reference cards][406]. This opens my Wiki page with Bash reference cards in a new Browser tab. In table B5 you see all of Bash's string, substring manipulations methods. So `${1   }` means work with function argument 1, `##` means cut away from left to right, and `*-` means until you reach any number of hyphens. This means, Bash uses only 7 symbols to cut out a substring.  
>
>In the last function `ihelp()`, I intentionally left my debug line to show you how I check, whether the control flow entered this function. I can switch this debug information on and off by setting the global variable `DEBUG` to `y`, when calling the script with the `--debug` option.
>
> That was easy, wasn't it? Now let take a look at the document parser in the next subsection.
>
> ![version doc help][3]
>
> 📚
> </details>
>
> ##### B.II.3) AWK Doc- and Help Parser
> 
> <details>
> <summary>📖  show me how AWK can create Bash Docs </summary>
> 📚
>
> You might be surprised, but the whole document parser, which gathers and prints out doc- and help text, consists of one single call of an over 40 year old Unix command and language. If you would like to learn more about AWK, you can visit my [AWK Wiki Home page][301] (and as always, clicking the link while pressing the Ctrl-key, in order to open the site in a new Browser tab).  
>
> AWK gets the string doc or help, which we passed to the function as argument and prints out any text, which it finds beween the keywords doc_begin and doc_end or help_begin and help_end. I use those keywords throughout my script, whenever I comment a section, a function or a task, and which I want to be printed out by the parser.  
>
> Now, you might want to take a look at the image below. I suggest you start at line 31, which explains every line of the AWK command, which starts at line 53. This line is refered to by the comment as line 1.
>
>That's it! In the next subsection, I will show you how to easily implement some user interactions with predefined answers. And as a side effect you will learn, how to pass a function argument as a reference. If you do not know what that means, you certainly will in a few minutes.
>
> ![AWK doc and help parser][4]
>
> 📚
> </details>
>
> ##### B.II.4) User Interaction
>
> <details>
> <summary>📖  show me how to interact with the script </summary>
> 📚i
>
> In order to delegate the handling of user interactions to a function, a mechanism to pass the user decision out a the function, is needed. Bash has several mechanisms in place to pass a value from a function back to its caller. Two of them are well known. The first is to define global variables, which is never, ever the way it should be done. The second involves so called command substituton, which has at least two disadvantages, and one of them is, that the function is run in a subshell.  
>
> The much better way, is passing an argument as a reference into the function. This means, that the function does not get the value of your variable, but its object's memory address and the function writes directly into this address to change its value. In one way or another, this is the mechanism all higher level languages have in place and it even works with Bash.  
>
> Now, let's see how that is done. First we pass a set of variable as arguments
> to the function `ask_user() "$arg1" "$arg2" arg3`. Please notice that `arg3` has neither a $ sign nor is it surrounded by `""` double quotes. That way we pass `arg3`'s reference to the function. Inside the function we assign it with `"$3"` to a local variable, which I called `__in_out`. The two underscores are Phython style and shall prevent, that the same name is also used outside of the function, because that wouldn't work out.  
>
> Since we now know the right way to get the user's decision out, let's see, what happens next. We have an `endless While-loop`, that calls the `read` command. The read command just stops the execution of the script and waits, until the user entered a string into the shell and pressed the return key. Let's assume the user, e.g, entered `a` and then pressed the return key. The value `a` gets assigned to the local variable `ANSWER`. We already know, what the case statement is doing next, it is looking for the value `a` and therefore, it jumps to line 38. The Bash interpreter then reaches line 42 and calls `eval __in_out='a'` and overwrites the object memory of arg3 we passed into the function. After that it reaches line 47 and returns to the calling function.  
>
> Just on a side note: instad of value `a` we could also have assigned a variable containing the value `a`, but even then the single quotation marks were needed, otherwise it would not work. We would have to write `eval __in_out "'ANSWER'"`. That's by the way a general problem, not only that of older languages like Bash. Something might work, if one knows exactly how to do it, but when their very strict syntax rules are not respected, one can try searching the internet for a useful help.
>
> All right, that's it, congratulation! That went really well. We already reached the end of one of the most informative and comprehensive free tutorials about Bash scripting, that can be found on the internet. After a short break, you probably also want to have a look at the [link section][52] below or even visit one of my other repositories. You can find all the links on the [Home page][402] of this Wiki repository. If you would like to make a donation you can go to the [About Me][53] section or click the Paypal Donate-button. 
>
> Thank you very much for reading this tutorial. I hope you enjoyed it!
>
> ![ask user][5]
>
> 📚
> </details>
>
> 📚
> </details>
> 
> 📚
> </details>
>
> ### C) The whole Script in text form
>
> <details>
> <summary>📖  C) show me the whole script in text form </summary>
> 📚
>
> ```Bash
> #!/bin/bash
> #shellcheck disable=SC2015
> 
> #==============================================================================
> #doc_begin---------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # Bash Script:  filename.sh
> # Framework:    own template
> # Syntax check: shellcheck
> # Autor:        Roland Benz
> # Date:         2. Dec. 2018
> # -----------------------------------------------------------------------------
> #doc_end-----------------------------------------------------------------------
> #help_begin--------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # Ways to run the script: 
> #   1.) to get help:         $ ./Scriptname --help
> #   2.) to get version info: $ ./Scriptname --version (or -v)
> #   3.) to get doc info:     $ ./Scriptname --doc
> #   5.) to run tasks:          get a complete task list with --help option
> #   5.1)  pattern:           $ ./Scriptname --task Task_1_<purpose>
> #   6.) run with debug info: $ DEBUG='y' ./Scriptname --debug
> # 
> # Show debug info:
> #   For full debug mode start your script with the following command. 
> #   | Command line: $ DEBUG='t' ./Scriptname.sh --debug
> #   | DEBUG='t'   : gives output for the code before main() calls get_options()
> #   | --debug     : gives output for the code after that.
> #   or start the script with: $ bashdb bashdb-options -- script script-args
> #
> # Useful navigation keystokes in vim's normal mode:
> #   gg, Shift-g   jump to start, end
> #   gd, gD:       jump to local, global function definition (word under cursor)
> #   gf:           jump to file under cursor
> #   Ctrl-o,-i,'': jump navigation history backwards, forwards, toogle
> #   g*, g#:       search for next word under cursor
> #   n, Shift-n    go to next search word forwards, backwards
> #
> # Vim manual folding: 
> #   zD, zf        delete, create fold (in visual mode)
> #   zM, zr, za    close, open all folds, toggle folds
> # -----------------------------------------------------------------------------
> #help_end----------------------------------------------------------------------
> #==============================================================================
> 
> 
> #==============================================================================
> #doc_begin---------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # TODO: here is the place where you put the framework related functions
> #         1.) version():          to print version info 
> #         2.) doc():              to print documentation info
> #         3.) ihelp()             to print available tasks and options
> #         4.) generate_doc()      to automatically parse the script with AWK
> #         5.) get_options():      to parse your script options
> #         6.) ask_user():         to navigate with user interaction
> #         7.) script_sourced_executed(): debug info
> # -----------------------------------------------------------------------------
> #doc_end-----------------------------------------------------------------------
> #==============================================================================
> 
> version() { # this function is called from get_options()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # version(): prints version information
>   # purpose: 
>   #   -v or --version: running script with these options will print the info
>   #
>   # TODO: write version info into the heredoc, that is the part 
>   #       between the EOF markers. Do not indent the last EOF!
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:version()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # Everything between the two EOF's will be printed 
>   cat << ____EOF
>     Author:  Roland Benz
>     Version: 1.0.0
>     Date:    12. Nov.2018
> ____EOF
> 
>   # return 1 to indicate that the script shall terminate
>   return 1
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> doc() { #this function is called from get_options()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # doc(): prints script information
>   # purpose:
>   #   --doc: running script with this options will print the doc info
>   # 
>   # TODO: write about the overall purpose into the heredoc, that is the part
>   #       between the EOF markers. Do not indent the last EOF!
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:doc()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
>  
>   # Everything between the two EOF's will be printed 
>   cat <<____EOF
>     
>     # =========================================================================
>     # I use this script for the GitHub repositories:
>     #  - I can apply the same substitution on all md files with sed.
>     #      For each file a backup copy is made and 
>     #      the changes made are printed by applying diff command.
>     #  - I can apply git commands on all repositories.
>     #  - I can start the script for different tasks 
>     #      depending on the command line options.
>     #  - I can print a list of tasks with --help (or --doc) option
>     #  - After each step there is a user interaction, which asks
>     #      whether to continue or to stop the script.
>     # =========================================================================
> ____EOF
> 
>   # print function descriptions
>   generate_doc "$1" "${1##*-}"
>   
>   # return 1 to indicate that the script shall terminate
>   return 1
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> generate_doc() { # called by the function doc()
>  
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # generate_doc(): this is a parser
>   #
>   # purpose:
>   #  1.) Used to generate all the function descriptions for the doc option.
>   #  2.) Used to generate the descriptions for the help option. 
>   #
>   # How it is called:
>   #  It prints the descriptions when the script is called with the 
>   #  following command line option:
>   #    --doc   # this calls the function doc() which then calls this
>   #              function.
>   #    --help  # this calls the function help() which then calls this
>   #              function.
>   #
>   # How it works:
>   #  The code in this function parses through this whole script and prints
>   #  each text, for which it finds the two markers doc._begin and doc._end
>   #  for the doc() and the two markers help._begin and help._end for the help()
>   #  (on a side note: the dot in (help._ instead of help_) is necessary so that 
>   #  the lines the line above and below is not printed by this function)
>   #
>   # TODO: set the markers "doc._begin", "doc._end", "help._begin", "help._end"
>   #       for each text you would like to have printed
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:get_options" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
>  
>   # line 1: awk call
>   # line 2-6: feed arguments into awk code
>   # line 7: single quotes to start AWK program
>   # line 8-15: BEGIN block, do this before file is read
>   # line 16-17: filters applied on every line in the files 
>   #             (these take only bash variables or match() must be used.)
>   # line 18-24: BODY block, do this for every line in the file
>   # line 25-27: END block, do this after file is read
>   # line 28: single quote to end AWK program
>   #          and file name to which to apply the AWK program
>   # Remarks: 1. bash variable as well as command line variables can be 
>   #             fed into AWK. 
>   #          2. use a backslash for at the end of each line for options
>   #          3. within the string use the backslash for special charcters
>   #          4. try to make one statement per line and end it with a
>   #             semicolon. Backslash to cut a statement into two lines 
>   #             works, but bash sytax check might compain.
> 
>   date="11.Nov.2018"
>   commandLineOption="$1"
>   docType="$2"
>   awk \
>     -v arg1="\t# Docu: \t automatically generated" \
>     -v arg2="${BASH_SOURCE[0]}" \
>     -v arg3="\t# Author: \t Roland Benz" \
>     -v arg4="$date" \
>     -v arg5="$commandLineOption" \
>     '
>       BEGIN {
>         ORS="\n";
>         print ("\n\t\t#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\n");
>         print ("\t" arg1 "\n\t" "\t# Script: \t " arg2 "\n");
>         print ("\t\t# Command line option: \t " arg5 "\n\t");
>         print ("\t" arg3 "\n\t" "\t# Date: \t " arg4 "\n");
>         print ("\n\t\t#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\n");
>       };
>       /'"$docType"'_begin/{doc=1;doc_b=1;doc_e=0;next;};
>       /'"$docType"'_end/{doc=0;doc_b=0;doc_e=1;next};
>       {
>         if (doc_b==1) {print ("..")};
>         if (doc==1) {print (NR-1 "\t"  $0)};
>         if (doc_e==1) {print ("..")};
>         doc_b=0;
>         doc_e=0;
>       };
>       END {
>       print ("\n" "end of script." "\n");
>       };
>     ' "${BASH_SOURCE[0]}"
> 
>   # returns the status of the last command
>   return
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> ihelp() { # this function is called from get_options()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # ihelp(): prints script information
>   #          (you will see all the available tasks, this scrip can run)
>   # purpose:
>   #   --help: running script with this options will print the help info
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:doc()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
>   
>   # print function descriptions.
>   # in the right variable you see bash style to cut the string stored in $1 
>   generate_doc "$1" "${1##*-}"
> 
>   # return 1 to indicate that the script shall terminate
>   return 1
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> get_options() { # this function is called from main()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # get_options(): Command line option parser
>   #
>   # purpose:
>   #   after starting this scipt this function will be called in main() 
>   #   it reads your command line string, parses the options
>   #   and acts as defined in the code below.
>   #
>   # options parsed:
>   #   the code below recoginizes:
>   #     -v and --version :        to print version info (ex. for function call)
>   #     --doc:                    to print doc info (ex. for function call)
>   #     --help:                   to print help info (ex. for function call)
>   #     --verbose and --debug:    to print debug info (ex. for function call)
>   #     -t and --task             to start script at task a particular task
>   #     -o and --output-file      to set the outputfile (ex. for global variable)
>   #     -o= and --output-file=    to set the outputfile (ex. for global variable)
>   #                               (not implemented, just here as examples)
>   #
>   # TODO: adapt the function for your own script options
>   #       only make an extra shift when an option takes a value (--option value)
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:get_options" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
>  
>   # unset the varibles (in case they are loaded from somewhere)
>   unset OUTPUTFILE
>   unset DEBUG
> 
>   # As long as there is at least one more argument, keep looping
>   # -gt is used if string ($#) shall be interpreted as integer
>   while [[ $# -gt 0 ]]; do
>     [[ $DEBUG == 'y' ]] && \
>       echo "--$LINENO ${BASH_SOURCE[0]}:start loop" || true
> 
>     # check the command line arguments string $@
>     key="$1"
>     case "$key" in
> 
>       # This is a flag type option. Will catch either -f or --foo
>       -v|--version)
> 
>       # call function to print version info
>       version
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:printed version" || true
> 
>       # return 1 to indicate that the script shall terminate
>       return 1
> 
>       ;;
> 
>       # Also a flag type option. Will catch either -h or --help
>       --help)
> 
>       # call function to print help info
>       ihelp "$1"
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:printed help" || true
> 
>       # return 1 to indicate that the script shall terminate
>       return 1
> 
>       ;;
>       # Also a flag type option. Will catch either -d or --doc
>       --doc)
> 
>       # call function to print doc info
>       doc "$1"
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:printed doc" || true
> 
>       # return 1 to indicate that the script shall terminate
>       return 1
> 
>       ;;
> 
>       # Also a flag type option. Will catch --verbose or --debug
>       --verbose|--debug)
> 
>       # Set global variable DEBUG to 'y' 
>       DEBUG='y'
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:set DEBUG='y'" || true
> 
>       ;;
> 
>       # This is an arg value type option.
>       # Will catch -t value or --task value
>       -t|--task)
> 
>       # Set global variable START_AT_TASK by shifting first
>       # global variable is used in function sed_in_files_md()
>       # as a CASE condition to call the right function
>       shift # past the key and to the value
>       START_AT_TASK="$1"; echo "$START_AT_TASK"
> 
>       ;;
> 
>       # This is an arg value type option.
>       # Will catch -c value or --cmd value
>       -c|--cmd)
> 
>       # Set global variable TASK_2_COMMAND by shifting first
>       # global variable is used in function sed_in_files_md()
>       # as a CASE condition to call the right function
>       shift # past the key and to the value
>       TASK_2_COMMAND="$1"; echo "$TASK_2_COMMAND"
> 
>       ;;
> 
>       # This is an arg value type option.
>       # Will catch -o value or --output-file value
>       -o|--output-file)
> 
>       # Set the global variable OUTPUTFILE by shifting first
>       shift # past the key and to the value
>       OUTPUTFILE="$1"
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:set OUTPUTFILE" || true
> 
>       ;;
> 
>       # This is an arg=value type option. 
>       # Will catch -o=value or --output-file=value
>       -o=*|--output-file=*)
> 
>       # No need to shift here since the value is part of the same string
>       OUTPUTFILE="${key#*=}"
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:set OUTPUTFILE" || true
> 
>       ;;
> 
>       # If nothing else matches, get in here
>       *)
>       echo "Unknown option '$key'"
>       [[ $DEBUG == 'y' ]] && \
>         echo "--$LINENO ${BASH_SOURCE[0]}:hit unknown option" || true
> 
>       # return 1 to indicate that the script shall terminate
>       return 1
> 
>       ;;
> 
>     esac
> 
>     # Shift after checking all the cases to get the next option
>     shift
> 
>   done
> 
>   # return status of the last statement executed.
>   # Important: make sure any line of debugging code always returns true (0)
>   # otherwise parts may only run in debug mode, and others not at all.
>   # this line a && b || c is always true, it means: 
>   #     if a is false go to c. 
>   #     if a is true go to b.
>   #     if b is false go to c
>   # but shellcheck warns about it, thats why in line 2, SC2015 is disabled
>   [[ $DEBUG == 'y' ]] && 
>     echo "--$LINENO ${BASH_SOURCE[0]}:return" || true
> 
>   return
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> ask_user() {
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # ask_user(): For user interaction
>   #
>   # Purpose:
>   #   Ask user wether he wants to:
>   #     Continue: does nothing (go to next line)
>   #     Return:   calls return statement (to leave the function or script)
>   #     Skip:     can be used outside to skip the next code block  
>   #
>   # Arguments:
>   #     $1:       name of the next code block (will be printed)
>   #     $2:       line number of the code that called this function
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:ask_user()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # assign input output variable to local variable
>   local __in_out="$3"
> 
>   # print line number and name of the next code block
>   echo; echo "line number: $2"  
>   echo "message: $1" 
> 
>   # print instructions
>   echo "apply (a), cont. with next in loop (c), break loop (b), terminate (t)?"
> 
>   # wait for, read and store user input into
>   local ANSWER
> 
>   # check users answer and act as explained in the function discription
>   # endless loop until a, b, c, or t are entered
>   while true; do
>     read -r ANSWER
>     case "$ANSWER" in
>       a) echo "you entered: a"
>         #return C Style with eval
>         if [[ "$__in_out" ]]; then
>           #shellcheck disable=2086
>           eval $__in_out='a'
>         else
>           echo "you forgot to pass in an output argument"
>           return 1
>         fi
>         return
>         ;;
>       c) echo "you entered: c"
>         #return C Style with eval
>         if [[ "$__in_out" ]]; then
>           #shellcheck disable=2086
>           eval $__in_out='c'
>         else
>           echo "you forgot to pass in an output argument"
>           return 1
>         fi
>         return
>         ;;
>       b) echo "you entered: b"
>         #return C Style with eval
>         if [[ "$__in_out" ]]; then
>           #shellcheck disable=2086
>           eval $__in_out='b'
>         else
>           echo "you forgot to pass in an output argument"
>           return 1
>         fi
>         return
>         ;;
>       t) echo "you entered: t"
>         #return C Style with eval
>         if [[ "$__in_out" ]]; then
>           #shellcheck disable=2086
>           eval $__in_out='t'
>         else
>           echo "you forgot to pass in an output argument"
>           return 1
>         fi
>         return
>         ;;
>       *) echo \
>         "apply (a), cont with next in loop (c), break loop (b), terminate (t)?"
>         ;;
>     esac
>   done
> 
>   # this line should never be reached
>   # return 1 to indicate that the script shall terminate
>   return 1
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> script_sourced_or_executed() {
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # scripts_sourced_or executed():
>   #
>   # Purpose:
>   #   Function to check whether the script is sourced or executed
>   #     1) if you started the script with the command below on the command line
>   #        then the script will be sourced from bash and your main() will not 
>   #        be executed. The same is true if you source this script into another
>   #        script, main() will not be executed.
>   #          $ . Scriptname.sh
>   #     2) if you make the script executable and instead of sourcing it, 
>   #        executing it with the following commands, the behaviour changes.
>   #        With the lines at the end of the script main() will then be run.
>   #          $ chmod +x scriptname.sh
>   #          $ ./scriptname.sh
>   #
>   # Variables:
>   #   DEBUG:        global variable (set in cmd line or with option --debug)
>   #   LINENO:       line number (bash magic)
>   #   BASH_SOURCE:  script name of sourced script (bash environment variable)
>   #   0:            script name of executed script (command line argument)
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:sourced?, executed?"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # compare basename of execution and source name 
>   if [[ $(basename "$0") == $(basename "${BASH_SOURCE[0]}") ]]; then
>     echo; echo "--$LINENO executed"
>   else
>     echo; echo "--$LINENO sourced from $0"
>   fi
> 
>   # return status of the last statement executed
>   return
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> 
> #==============================================================================
> #doc_begin---------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # TODO: This is the place where you put your:
> #         1.) sourced modules (need not to be executable, but can be)
> #             they are started in the current shell (script or -bash). 
> #             any variable you export , any directory you change take affect 
> #             in the current shell. 
> #             when the script stops they are still visible. 
> #               source or . filename
> #         2.) your executed modules (need to be executable +x flag)
> #             they are started in a new shell. any variable you export, any
> #             directory you change is only visible as long a the script runs.
> #             i.e. the environment of the calling script is not affected.
> #               ./filename  (./ means current directory)
> #               filename    (not necessary when directory is in $PATH)
> #
> # Additional comments:
> #         3.) the following script prints the process number. 
> #             if sourced, that of the current shell. 
> #             if executed that of a newly created subshell.
> #                #!/bin/sh echo $$
> #         4.) if you have two scripts a and b, and you start a, the only way 
> #             the current starting shell is affected by b, is when both a and
> #             b are sourced.
> #         5.) $(func) also starts a subshell to execute func. But in this case
> #             not even the echos in func() are visible in the current shell.
> #
> #Examples and shellcheck behaviour:
> # shell.check disable=SC1091   # if shell.check complains about sourcing
> # shell.check source=./M_01.sh # this has no affect, shellcheck still complains
> #. ./M_01.sh                  # this means source M_01.sh
> #./M_01.sh                    # this means executing M_01.sh
> # -----------------------------------------------------------------------------
> #doc_end-----------------------------------------------------------------------
> [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:sourced modules" 
> # -----------------------------------------------------------------------------
> #==============================================================================
> 
> # shellcheck disable=SC1091
> 
> 
> 
> # -----------------------------------------------------------------------------
> 
> 
> 
> #==============================================================================
> #doc_begin---------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # TODO: This is the place where to put your: 
> #
> #       1.) shell variables (have global scope in script and functions)
> #           (define all other variables within functions with scope "local")
> #
> #       2.) function definitions (API)
> #           load_file_vars():         generate filesystem related global vars
> #           check_filelist():         check the file list
> #           check_dirlist():          check the directory list
> #doc_end-----------------------------------------------------------------------
> [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:function definitions" 
> # -----------------------------------------------------------------------------
> #==============================================================================
> 
> # ** GLOBAL VARIABLES **
> # -----------------------------------------------------------------------------
> 
> 
> # ** FUNCTIONS **
> # -----------------------------------------------------------------------------
> 
> 
> load_file_vars() {
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # load_file_vars(): For Task I
>   # Purpose:
>   #   prints filesystem information in order to visually check:
>   #     => to make sure you apply the script to the right direcory 
>   # Arguments:
>   #   $1: directory the script must be and run (take no risks)
>   #     => qoolixiloopAgithub/ (that's my local directory)
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:load_file_vars()" 
>   # ---------------------------------------------------------------------------
>   #===========================================================================
> 
>   echo "--------------------------------------------------------------"
>   # running script: extract filename and path information
>   fullpath_with_scriptname=$(realpath "${BASH_SOURCE[0]}")
>   echo; echo "--$LINENO \
>     fullpath_with_scriptname: $fullpath_with_scriptname"
> 
>   relativepath_no_scriptname=$(dirname "${BASH_SOURCE[0]}")
>   echo "--$LINENO \
>     relativepath_no_scriptname: $relativepath_no_scriptname"
> 
>   fullpath_no_scriptname=${fullpath_with_scriptname%/*}
>   echo "--$LINENO \
>     fullpath_no_scriptname: $fullpath_no_scriptname"
> 
>   # cd into the script directory (to be sure)
>   cd "$fullpath_no_scriptname" || return
>   echo "--$LINENO \
>     pwd: $(pwd)"
>   scriptname=$(basename "${BASH_SOURCE[0]}")
>   scriptname_=${fullpath_with_scriptname##*/}
>   echo "--$LINENO \
>     scriptname: $scriptname"
>   echo "--$LINENO \
>     scriptname: $scriptname_"
> 
>   parent_directory=${fullpath_no_scriptname##*/}
>   echo "--$LINENO \
>     parent_directory: $parent_directory"
>   echo "--------------------------------------------------------------"
> 
>   # make main() know, if script is running in the wrong directory
>   if [[ $parent_directory != "$1" ]]; then
>     
>     # return 1 to indicate that the script shall terminate
>     return 1
>   
>   fi
>   
>   # return status of the last statement executed
>   return
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> check_filelist(){
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # check_filelist(): For Task II and Task III: 
>   # Purpose:
>   #   makes a list of all files to which you will apply your script
>   #   check the output before you move on
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:check_filelist()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # create a file list with all Home.md files
>   local filelist="$1"
>   echo; echo "--$LINENO filelist: $filelist"; echo
> 
>   # loop through list and print the file infos
>   for file in $filelist; do
>     # if $file exists (-e) go on
>     # otherwise continue with next file in $filelist
>     [ -e "$file" ] || continue
> 
>     # print file infos
>     echo "--$LINENO this file (relative path): $file"
>     fname=$(basename "$file")
>     echo "--$LINENO has the name: $fname"
>     fdir=$(dirname "$file")
>     echo "--$LINENO and is in the directory: $fdir"
> 
>   done
>   
>   # return status of the last statement executed
>   return
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> check_dirlist() {
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # check_dirlist(): For Task IV: 
>   # Purpose: 
>   #   makes a list of all directories to which you will apply your script
>   #   check the output before you move on
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:check_dirlist()"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   #create a file list with all the directories 
>   local dirlist="$1"
>   local pwd_script="$2"
>   echo "--------------------------------------------------------------"
>   echo; echo "--$LINENO dirlist: $dirlist"; echo
>   echo "--------------------------------------------------------------"
> 
>   # loop through list and print the directory infos
>   for directory in $dirlist; do
> 
>     # if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     [ -e "$directory" ] || continue
> 
>     # print directory infos
>     echo "--------------------------------------------------------------"
>     echo "--$LINENO this directory (relative path): $directory"
>     echo "--$LINENO pwd: $(pwd)"
>     echo "--$LINENO pwd_script: $pwd_script"
>     echo "--$LINENO ls directory: $(ls "$directory")"
>     echo "--------------------------------------------------------------"
> 
>   done
> 
>   # return status of the last statement executed
>   return
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> function main() {
> 
>   #============================================================================
>   #doc_begin_main--------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # main()
>   #
>   # Purpose:
>   #   Here is the place where you call your functions.
>   #   Every instrustruction, command or function is started here.
>   #   No code outside this function should be running automatically.
>   #   This also means, that when this script is source by another script,
>   #   no code from this script is executed or sourced automatically.
>   #
>   # TODO: create your own tasks, 
>   #       try to outsource repetitive tasks into functions.
>   # ---------------------------------------------------------------------------
>   #doc_end_main----------------------------------------------------------------
>   #============================================================================
>  
>   # ---------------------------------------------------------------------------
>   # Framework related tasks
>   #
>   # Purpose:
>   #   get_options(): parses the command line sting 
>   #                  reads passed option arguments and takes defined action:
>   #                   - prints doc or version strings if script is executed
>   #                     with ---doc or with --version options and exits script.
>   #                   - prints debug info if script is run with --debug option
>   #                 $@: passes the command line arguments to the function
>   #                 $?: catches the return status of the last command.
>   #
>   # TODO: adapt and improve the framework.
>   # ---------------------------------------------------------------------------
>   # Code
>   if ! get_options "$@"; then exit 1; fi
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}: \
>         $?", "$*", "$OUTPUTFILE", $DEBUG  || true
> 
>   #doc_begin_main; help_begin--------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # main(): user related tasks
>   #
>   # Purpose
>   #
>   # TODO: write your own tasks.
>   #       list them under Purpose.
>   #       this will be printed when called with option --help (and --doc)
>   # ---------------------------------------------------------------------------
>   #doc_end_main; help_end------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:main()" 
>   # ---------------------------------------------------------------------------
> 
> 
>   case "$START_AT_TASK" in
>     #doc_begin_main----------Task_1_<purpose>----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_1_<purpose>
>     #   to make sure you apply script to direcory <yourDirectory>
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_1_purpose)
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_2_home_md?"
>       if ! ask_user 'Task_2_<purpose>' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
> 
>       # Code 
>       if ! load_file_vars "yourDirectory"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
>  
>       # and leave (;;) or  move on (;&) 
>       ;&
>   
>     #doc_begin_main----------Task_2_<purpose>------------------------------------
>     # -------------------------------------------------------------------------
>     # Task_2_<purpose>:
>     #   to apply your task to a list of files
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_2_purpose)
>       # Code 
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to go on?"
>       if ! ask_user 'Task_2_home_md' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
>       
>       # a.) list of all files to which you will apply your script
>       local filelist_Home_md="./*.md"
>       if ! check_filelist "$filelist_Home_md"; then
>         echo "exit: $LINENO"; exit 1
>       fi
> 
>       # b.) what is your_Function doing 
>       local dirbak_Home_md=./bak_Home_md/
>       if ! your_Function "$filelist_Home_md" "$dirbak_Home_md"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # and l eave (;;)  or  move on (;&)
>       ;&
> 
>     #doc_begin_main----------Task_3_<purpose>----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_<purpose>: 
>     #   to apply your task to a list or directories
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_purpose)
>     # Code 
>       
>     # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_3_git_diff_HEAD?"
>       if ! ask_user 'Task_3_git_status' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
>       
>       # list of all directories to which you will apply your script
>       local pwd_script    # shell.check warns to make 2 lines, because the
>       pwd_script="$(pwd)" # return value would be ignored in a 1 liner
>       local directorylist="./*yourPattern/"
>       
>       # check directory list
>       if ! yourFunction "$directorylist" "$pwd_script"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # and leave (;;)  or  move on (;&) 
>       ;&
> 
>     *)
>       # Code 
>       echo; echo "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<" 
>       echo ">>> run with option: --task Task_{valid task name}"
>       echo ">>> to get list run with option: --help"
>       echo "<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<"; echo
>       ;;
>   esac
> }
> # -----------------------------------------------------------------------------
> 
> 
> 
> #==============================================================================
> #doc_begin---------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # Python style: run main() if this script is executed but not if it is sourced
> # -----------------------------------------------------------------------------
> # I) With the following two lines of code the main() function will be executed,
> #    when you EXECUTE the script "Scriptname" with ./Scriptname.sh
> #    in all other cases, where the script is sourced, main() will not be run.
> #    Let's take a look what the two lines mean:
> #       unset BASH_SOURCE 2>/dev/null
> #       test ".$0" != ".${BASH_SOURCE[0]}" || main "$@"
> #    The first of the two lines tries to unset BASH_SOURCE, if that works out,
> #    your script is most certainly somewhere it should not be, and main() is 
> #    not called. 
> #    The second line tests the condition ".$0" != ".${BASH_SOURCE[0]}". Because
> #    BASH_SOURCE is a reversed stack, this condition is true when the script is
> #    sourced (from another script). The reason is, because then $0 holds the
> #    name of the executed and "${BASH_SOURCE[0}}" the name of the sourced
> #    script. If you source your script on the command line with 
> #    $ . ./Scriptname or $ . Scriptname, then bash is executing your script and
> #    $0 holds the name "-bash". The two bars ( || ) mean that the expression on 
> #    the right side is only executed, when the left side is false.
> #    Check out the following four cases
> #      test 1 == 1 || echo test1   # not printed
> #      test 1 == 2 || echo test2   # printed
> #      test 1 == 1 && echo test1   # printed
> #      test 1 == 2 && echo test2   # printed
> #
> # II)A side note with respect to command line arguments stored in "$@":
> #      The command line string's scope is the script. It is not visible inside
> #      any function. There are at least three ways to access the arguments.
> #      1.) store them into a global variable args=("$@") and access them 
> #          inside the function with "${args[0]}", "${args[1]}", ...
> #          $@ does NOT contain the calling script as first argument, and 
> #          therefore "${args[0]}" does not contain the calling script.
> #      2.) pass them as "$@" as has been done below for the main() function.
> #          pass additional arguments before $@, like so:
> #           func "$arg1" "$arg2" "$arg3" "$@"
> #           after processing the three arguments use shift 3 then you can 
> #            access them with the same numbers as in the scope of the script
> #      3.) pass them as arguments to the function, i.e. as "$0", "$1", ...
> #          but be careful not to change the order, e.g. like so, $3, $1, $2
> #          because then you would have to access command line argument $3 with
> #          $1 inside the function, and that's a bit of a mess.
> #      4.) in extended debug mode (e.g., #!/bin/bash -O extdebug) or with shopt
> #          (e.g., shopt -s extdebug) there is a global variable BASH_ARGV which
> #          you can access.
> #    In this script I use 2.) when I need all command line arguments and 3.) if 
> #    if I only need a subset.
> # -----------------------------------------------------------------------------
> #doc_end------------------------------------------------------------------------
> [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:before calling main()"
> # -----------------------------------------------------------------------------
> #==============================================================================
> unset BASH_SOURCE 2>/dev/null
> test ".$0" != ".${BASH_SOURCE[0]}" || main "$@"
> # -----------------------------------------------------------------------------
> if [[ $? == 1 ]]; then exit 1; fi
> [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:leaving script"
> # only exit if not sourced 
> # otherwise it would also stops execution of calling script
> test ".$0" != ".${BASH_SOURCE[0]}" || exit 0
> # -----------------------------------------------------------------------------
> ```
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
> [Bash Wiki: Learning Bash from example][403]  
> [Bash Wiki: Bash Cheet-Sheet][405]  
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
qoolixiloop, 2. Dec. 2018  




[//]: # (links only needed for 'qool-tmux-loop.wiki')

[1]: pictures/Bash_sed_and_git_to_all_repos_overview.png
[2]: pictures/get_options.png
[3]: pictures/version_doc_ihelp.png
[4]: pictures/generate_doc.png
[5]: pictures/ask_user.png
[50]: https://carbon.now.sh
[51]: #-the-bash-template
[52]: #-links
[53]: #-about-me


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

[303]: https://github.com/qoolixiloop/qool-awk-loop/wiki/awk-cheet-sheet
[304]: https://github.com/qoolixiloop/qool-awk-loop/wiki/bash-script-with-awk-to-learn-from-example
[403]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-script-to-learn-from-example
[404]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-script-template
[405]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-scripting-cheetsheet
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
[1304]: https://github.com/qoolixiloop/qool-tmux-loop/wiki/tmux-cheet-sheet
[1305]: https://github.com/qoolixiloop/qool-tmux-loop/wiki/tmux-start-up-script
[1503]: https://github.com/qoolixiloop/qool-.vimrc-loop/wiki/My-.vimrc-configruation-file-explained-in-detail


