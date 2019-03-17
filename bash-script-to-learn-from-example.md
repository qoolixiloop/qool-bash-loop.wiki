<h1 align="center"> qool-bash-loop.wiki </h1>
<h2 align="center"> Learn BASH Shell-and-Command-Language from example </h2>


### 💖 Welcome Dear Friend!  
> You are visiting the qoolixiloop **Bash Wiki**. Even though this web page might look small at first sight, it contains over 5000 lines of text, code and images. Please read on, if you like to find out, how you can profit from it.  
> Enjoy!  
> :sparkles:


### ⏳ TL;DR 
> Usually, **Bash** is only one of many programming languages Linux professionals use. Especially, if it is used only from time to time, switching to it again is easy, if one either has an eidetic memory or a good example script at one's fingertips. For all those not like BBT's Sheldon Cooper, this Wiki page might be a real game-changer. Please click the button below to see what you can learn from the content of this site.  
> <details>
> <summary> 📖  show more about the content of this site </summary>
> ⏳
>
> #### What the script is used for and what can be learned from it
>
> <details>
> <summary> 📖  show me more about use cases and language constructs  </summary>
> ⏳
>
> The script is a work in progress and I use it to **build my web pages on GitHub**. It helps me to automate tasks that affect many files or folders in exactly the same way. Instead of clicking the same things again and again, the script asks me step by step, what I want it to do, and whether I want the chosen task also to be applied to this file or that folder. This is a huge time saver when working on 30 repositories simultaneously.  
>
> The main tasks I can perform are the **communication with Git and GitHub** and **pattern search and replace with SED and GREP**. Because there is a growing number of tasks in the script, a **Doc and Help function** is in place, which tells me, how to call a task and what it is doing. For that reason, I decided to write a small **parser in AWK language**, that searches for the keywords `help` or `doc` and then writes out the help or doc text, which I wrote for each task, into the open shell. And in order to have more flexibility for certain tasks, I can also call the script with options and local or global variables. To be able to do so, I had to implement a **command-line-options parser**.  
>
> In order to make all this work, I used all the usual language constructs, like **reading, writing, searching, replacing or deleting text** in files, making use of **Regex** search patterns, working with **strings and cutting out substrings**, as well as the shell's data structure to **construct, print and loop through arrays**, using **for- and while-loops**, as well as **if- and case-statements**, and implemented many user interactions by **reading and writing text from and into the shell**. But I also implemented some less known components offered by shell scripting languages, like **passing and returning function arguments as a reference** instead of passing them as a value, as well as making the script **only call the main() function when it is exectuted**, but not, when it is sourced by another script.  
>
> Now, I hope this was not too long to read and you are even more curious about
> what comes in the next section [The Bash Script][51].  
> ⏳
> </details>
>
> #### How the code is presented to work as a reference
>
> <details>
> <summary> 📖  show me the website's main objective </summary>
> ⏳
>
> The main objective is to present Bash code in such a way, that it naturally becomes your personal first choice to visit this page, when a specific question arises, about how to do things, you probably already struggled once in the past. For that reason, I decided to use **nicely highlighted pictures of my Bash code**, to make it easy to read. And because code is usually not easy to read, there is a lot of **help text**, describing what the script, its functions and the used language constructs do. To allow you to use the **Browser's search function**, the whole code is also available here in its original text form.  
> ⏳
> </details>
>
> #### Why it makes sense using a huge Bash script 
>
> <details>
> <summary> 📖  show me the reason for this approach </summary>
> ⏳
>
> A general problem when learning a language, e.g. with YouTube videos, is that one is suddenly drawn into the details and **the big pitcure** fades away. This is mainly the reason, why I wanted a **simple framework** containing a **main() function**, that is called, when the script is executed, and which is used to call all the functions, that are defined in the same script. That's nothing new, most languages are naturally designed to do it that way. What is less known, is that **like in Python**, a simple two liner is enough to make that also work in Bash scripts.  
>
> The main problem with **huge scripts** though, is that they are not easy to scroll. An effective solution to that, and with the nice side effect of always having the big picture back with one keystroke, is to use **folding**. Folding allows to switch between the different levels of detail and it is also the way, I am going to present the text and code on my web pages. At one click the big picture is shown and with another click one digs deeper into the details.  
> ⏳
> </details>
>
> ⏳
>
> </details>


### 📚 The Bash Script
> This section contains my Bash script, which I use to automate frequent tasks for building my Markdown webpages on GitHub. I made nice images of most parts of my code and added a lot of explanations. There is also a button which opens the whole code in text form. It allows to make a text search with the Browser's search function.  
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
> and especially the parts about processing the command-line-options and parsing the script for help and doc information is very useful and instructive.  
>
> The third subsection, **User defined Functions**, is extremly easy with respect to the Git and GitHub part and rather challenging with respect to the SED and  GREP part. Both Unix command-line-utilities as well as their powerful alternative AWK are over 40 years old, but still widely used. You will probably recognize many of the same concepts in newer tools and languages.  
>
> The fourth subsection covers the **Main()** function and is very easy to understand.  
>
> And finally, there is also a section below, which contains **the whole code in text form**.  
>
> All images in this sections were made with a Vim Plugin that sends the code to [Carbon.Now.Sh][50]  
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
> Now, this is a **very important** paragraph, because it explains what happens, when the script is called from command line, i.e. the data and control flow through the script. Lets assume we want to execute the task, which shows the Git status of all repositories with the command `./thisScript --task Task_3_git_status` and the script looks like the one you can see below this paragraph. The shell reads **line 1** and sees the so called shebang containing Bash, and starts the Bash interpreter. The Bash interpreter now reads line by line, it ignores empty lines and comments and sees the function definitions between **line 25 and 37** which it reads from the harddisk into memory. Then it reaches **line 65 to 69** and if there were other scripts to source or global variables, it would load them into memory. Then it reads the **lines 70 to 197**, sees the function definitions, and loads them into memory, until it reaches **line 198**. Up to now, nothing has been executed, and the Bash interpreter now checks on that line, whether the script is not sourced by another script, but run from command line and only in that case, it starts the main function with the command `main "$@"`. Because of the "$@", it passes all the command line arguments to it. Now, the execution of main starts at **line 99**. The Bash interpreter then reaches **line 115** and sees the framework function `get_options "$@"`, jumps to **line 33** and passes all command line arguments to the function. Inside `get_options()` the command line arguments `--task` and `Task_3_git_status` are check against some logic, which will be discussed in the next section and sets the global variable `START_AT_TASK` equal to `Task_3_git_status`. After that the Bash interpreter jumps back to **line 115** and goes on, until it reaches **line 147**. The case statement now checks what value was assigned to the global variable `START_AT_TASK`, sees `Task_3_git_status` and jumps to **line 163**. Between **line 163 and 164** there is, which we will see later, some code to load the repository names, ask the the user whether he wants to apply the task to the next repository and then jumps to **line 88** and executes the function `git_status_dirlist "$all_repos"`. Inside the function there is some user interaction and the function `git status repository` is called in a loop for all repositories. When finished the Bash interpreter jumps to **line 164** and moves on in the same manner until it sees a `;;` or the user tells it to stop. At that point the Bash interpreter jumps to **line 199** and leaves the script.  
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
> All right! That went really well. We already reached the end of the first part of this tutorial. Next we are going to cover my user defined functions and learn, how to get filesystem information into a variable, how to peform file search and manipulation with the commands GREP and SED as well as, how the needed Git commands are used to save all the local work and send it to the remote repositories at GitHub. 
>
> ![ask user][5]
>
> 📚
> </details>
>
> 📚
> </details>
> 
>
> #### B.III) The User defined Functions
>
> <details>
> <summary>📖  show me some useful user defined functions </summary>
> 📚
>
> ##### B.III.1) File and Directory info
>
> <details>
> <summary>📖  show me how to get file and directory infos </summary>
> 📚
>  
> The image below contains three functions. The first function `load_file_vars()` serves me as a reminder, what the commands `realpath`, `dirname` and `pwd` return and how I can cut the strings to extract useful substrings. The second function `check_filelist()` shows, how to loop through a list of files, that has been passed as an argument to the function, and prints some filesystem information. The third function `check_dirlist()` does the same as the second function, but instead of a list of files, it receives a list of directories.  
>  
> That's it! Nothing special about that, one just needs to have an example at hand, because this stuff is needed frequently.  
>
> ![file and directory info][6]
>
> 📚
> </details>
>
> ##### B.III.2) Git and GitHub
> 
> <details>
> <summary>📖  show me how communication with Git and Github works </summary>
> 📚
>
> The function below shows, how to loop through a list of local repositories, create local snapshots of one's work and load them into the remote repositories at GitHub. On the way, one gets status information about the repositories and some user interaction is in place, to make sure, no step is done without explicit permission of the user.  
>
> That's it already! Nothing difficult with respect to Bash. In case you struggle with the Git commands, you might want to visit my [Git Wiki page][704] (and as always, clicking the link while pressing the Ctrl-key, in order to open the site in a new Browser tab).  
>
> ![git][8]
>
> 📚
> </details>
>
> ##### B.III.3) SED File Manipulations and Substitutions
> 
> <details>
> <summary>📖  show me how SED works </summary>
> 📚
>
> This is already the last subsection of the user defined functions. At this point it is didactically useful to mention my Wiki page about [reading from and writing to files line-by-line][407]. It is a small tutorial discussing a sample script and presenting three solutions, about how to go through files line-by-line, process them and write the solution line-by-line into another file. The reason, why I did not use one of those approaches in the script of this tutorial is, because I needed some sort of look ahead to be able to decide, what to do with the current lines. And that is why I used SED instead. SED has a loop over the input file already integrated and comes with some very useful options and commands, that allow, e.g., to read from or write to a defined range of lines. This can also be combined with an extended Regex pattern to filter out lines, as well as for substitutions within a line, in which a second pattern can be applied and searched for matches. SED as well as GREP are very strong Regex tools and easy to use, if one is experienced in using Regex. But even then, one has to be very careful, mainly because there exist slightly different versions of Regex interpreters, like Basic-, Extended- or Perl-style, with slightly different syntax and semantics for certain symbols. In case you struggle with Regex patterns, you might also want to visit my Wiki pages about [SED][903], [GREP][905] or [AWK][303], which each have a section or a link to a page, in which I cover Regex in much more detail.  
>  
> I would like to start with a little overview of the code in the four images below. The first function `sed_in_files_md()` is used to loop through all the files, that are passed to it. It makes a backup and then starts the right function, depending on the task, that was chosen, when calling the script. The file list is assigned on **line 35** and on **line 36 to 43** the arguments for the function `sed_wrapper()` and on **line 44** the argument for the function `sed_append_url()` are assigned. The function `sed_wrapper()` is just a wrapper for the SED command line utility and helps me to avoid syntax errors, by assigning all the input arguments to predefined patterns. Because each SED command, has its very own rules about how the sed script should look like, there is much potential to forget, how it should be done. The function `sed_append_url()` adds the URL references of my newly created web pages to all the other webpages. This is handy, if I want to place links between the pages and their number is steadily growing.
>  
> Now, we can take a closer look at what happens in the function `sed_in_file_md()`. With **line 63 and 87**, a backup of each file is made. And with **line 56**, a temporary file is created, which we use temporarily to create the new changed file versions. It is later used to overwrite the original file and then deleted. At **line 66**, a for-loop is looping through the file list and **line 70** is checking, whether the file is indeed a file and whether it is readable. The code starting at **line 72** contained the user interaction, we already know from other fuctions and which I remove for didactical reasons. At **line 95** a case statement is checking the task option, which was given, when starting the script and after that, it is calling the right function. Finally at **line 126** the changes made on a file are printed out into the shell.  
>
> ![sed in files md][9]
>
> The next two images below show the function `sed_wrapper()`, which helps me to make some commands of the SED command line utility easier for me to use. SED has some ingredients needed, to be used as a very low level language, but I mainly use it for simple file manipulations, such as search or replace, delete, append, insert or print regex matches. The function `sed_wrapper()` is divided into two parts, each shown in its own image below. The first part reads the command I would like to apply and creates the appropriate SED script for the SED command. The second part then receives the SED script from the first part and carries it out. There are two options, on how this can be done and a user interaction asks the user, which option to choose. One option is to actually apply the changes to the file and the second option is to just simulating the changes and showing the effects in the shell. This is mainly another security measure, because SED has no undo button. Three additional security measures I have availabe, are automatic backup files, Vim buffers and Git snapshots.  
>
> Now, let us quickly skim through the less interesting code and then take a closer look at the important parts of the code. At **Line 32 to 52** I am just assigning the imput arguments to human readable variables and then check that the expected number of arguments have been passed to the function. And **Line 56** shows one way, on how to empty a file. At **line 64 to 68** theseparator for the SED script is assigned. In case it was not specified, when calling the script, the default separator `/` is used. A situation, in which we might not want to use the default forward slash as separator, is when we make regex searches for file directories and URLs, which also contain forward slashes. If SED sees too many of those forward slashes with a different meaning than that of a separator, it gets confused. One way to go would be to escape all forward slashes with a backlash `\`, but that suddenly gets messy. The easier way is to just apply another separator symbol that is rarely used like the pipe `|`. Between **line 70 and 153** there is a case statement, that checks, with which command the script has been called. Let us assume we started the script with the option `--cmd p` in order to print the results of a Regex search into the shell. The case statement then reads `p` in the variable `$command` and jumps to line 115. Between **line 117 and 125** an if-else statement checks the global variables that were passed to the script. Depending on which global variables are not empty, one of three different ways of creating the SED script is chosen. The variable `addressRange` is either one single line number or a range of the form `M,N`, which means from line M to line N. The `regexRange` is either one Regex of the form `/pattern/` or two Regex of the form `/pattern_from/,/pattern_to/`, which means from line with first occurence of `pattern_from` to line of first occurence of `pattern_to`. As can be seen in **line 118**, the SED print command allows to combine the `addressRange` and the `regexRange`. Some commands need or allow to pass `commandOptions`, wich, e.g. in the case of the commands `a` and `i` for append or insert, would be the `TEXT` to be appended or inserted into the file. That is how the SED scripts are created for each of these commands. The Bash interpreter then jumps to **line 153** to end the case statement and echoes the SED script to the screen. We now also jump, directly over the image below and to the text, discussing the second image of the `sed_wrapper()` function, where we take a closer look at what happens in that second part of the `sed_wrapper` function.  
>
> ![sed wrapper part 1][10]
>
> This second part of the function `sed_wrapper()` contains user interactions, which allow the user to first check the proposed changes and then either apply them to the file or just print them into the shell. In **line 11** a case statement checks the user's choice within the variable `answer`. Let's assume the user typed a `b` or a `c` in order to print the results of his Regex search. The case statement then jumps to **line 65**. If the user started the script by defining the global varible `COMMAND_LINE_OPTIONS`, which will be caught in the `main()` function, then passed on, and assigned to the local variable `commandLineOptions`, then the line 69 is used, and if not, then line 72 is used. For the SED print command we would choose the SED command line option `-n`, which means that only the matches of the search should be printend into the shell, but not the file as well. Let us assume, this is what we did, then the SED command on **line 69** will be executed. The SED command line utility, expects a SED script, a file to read from, followed by a file to write to. If no output file is given like in line 69 then, the result is printed into the shell. The two hard coded SED command line options `-E` and `-e` mean Extended Regex, and execute the string that follows as SED script. 
>
> That's it! If you like to learn more about SED and Regex, please visit the [SED page][903] of my [Linux Wiki][902]. There, you will learn more about how SED work. I also extensively tested this `sed_wrapper()` function, and present a little tutorial of my test script, which shows an example of all the different ways, the `sed_wrapper()` function can be used.
>
> ![sed wrapper part 2][11]
>
> The last image below shows the function `sed_apppend_url()`. The function is not easy to understand, even though it is exremely well documented. I also added search tags for it. When opening the section with the whole code in text form, the Browser can be used to search for keywords like SED or GREP and one jumps directly into the line of this function. For didactical reasons, I removed a lot of code for the image below, which is needed to catch all cases that might occur. I called them alternatives, because using the word `case` might be confusing.  
>
> I would like to pick out just three ranges, which might be instructive. In **line 82**, an array is filled with strings and in **line 87**, a while loop, is looping through the array. In **line 93**, we can see, that grep can not only be used for directories and files but also for single strings. Just echo the line to standard output and the pipe `|` is used to read standard output, into standard input. At **line 118** we see, how a pattern for something like `[123]:` or `[1234]:` is formulated. The first square bracket is meant to be literal and must be escaped with a backslash. The following two square brackets are used as Regex symbols, which define Regex classes. 0-9 inside a class means any digit. The following braces or curly brackets are also used as Regex symbols, which define quantifier ranges. 3,4 means, that what was mentioned directly before it, must be present exactly between tree and four times to match the pattern. In this case three or four digits. The closing square bracket with literal meaning at the end does not need to be escaped, because there is no other opening square bracket left, to build another Regex class. And a colon as last symbol has no special meaning in Regex language and does therefore, not have to be escaped. At **line 152** SED command line utility is used for the first time to not only read and search, but also write text into file. This is done with the redirection symbol `>`. The SED command appends a line to the file at a certain line number. The `-E` flag means, extended Regex shall be applied. The command is defined just above and says that at a certain line `N` the command `cmd` shall be applied for the string `text`. In this case the command is `a`, which means append.  
>
> That's it! We mastered the third section of this tutorial. The fourth section, which comes next, covers the `main()` function. With all we have learned so far, this will be a simple task.  
>
> ![sed append url][12]
>
> 📚
> </details>
>
> 📚
> </details>
>
> #### B.IV) The Main() Function 
>
> <details>
> <summary>📖  show me how to structure the tasks in the main() function </summary>
> 📚
>
> In subsection B.I) Framework Overview, we already learned, how the data and control flow works within the main function. For didactical reasons, I removed a lot of code, but this is not an issue, because each task follows the same pattern.  
>
> Good, then let's start taking a closer look at what I left in the function. At **line 8** `get_options` function is called. You might remember, this contains the procedure to extract the command line option from the command we used to start the script. Once this is done the global variable `START_AT_TASK` is set and the case statment at **line 13** knows at which predicate or flag it must jump. Let's assume the script was started with the option `--task Task_3_home_md` which means, that we would like to make a change in all the Wiki Home.md files. The case statment jumps to **line 21** and then the Bash interpreter reaches **line 24 and 25**. First a filesystem pattern is assigned to the variable `filelist_Home_md`, which is then passed as argument to the function `check_filelist`. As we saw earlier, this function prints all file names stored in the variable `filelist_Home_md`. At **line 36** the function `ask_user` is called, which halts the script and wait for the user to anwer the question asked. Let's assume, we decided, we would like to move on with the task and after assigning the global variables, with which we called the script, the Bash interpreter reaches **line 77** and calls the function `sed_in_files_md`, which loops through the files in the variable `filelist_Home_md` and, e.g., calls the function to apply a SED search and replace task, depending on the command line option we chose, when starting the script. The bash interpreter then reaches **line 120**, leaves the case statment, and after the line that follows, also the `main()` function. The programm then jumps back to the line, which called the `main()` function, checks whether `main()` returned without an error and then exits the script.  
>
> That's it, congratulations! You have successfully mastered one of the most informative and comprehensive free tutorials about Bash scripting, that can be found on the internet. After a short break, you probably also want to have a look at the [link section][52] below or even visit one of my other repositories. You can find all the links on the [Home page][402] of this Wiki repository. If you would like to make a donation you can go to the [About Me][53] section or click the Donate Paypal-button.  
>
> Thank you very much for reading this tutorial. I hope you enjoyed it!  
>
> ![main function][7]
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
> 
> #==============================================================================
> #doc_begin---------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # Bash Script:  SED substitution on all md files.
> #               Git diff, status, add, commit and push on all repos.
> #               Automatic generation of docs.
> # Framework:    own template
> # Syntax check: shellcheck
> # Autor:        Roland Benz
> # Date:         01.Dez.2018
> # -----------------------------------------------------------------------------
> #doc_end-----------------------------------------------------------------------
> #help_begin--------------------------------------------------------------------
> # -----------------------------------------------------------------------------
> # Ways to run the script: 
> #   1.) to get help:         $ ./Scriptname --help
> #   2.) to get version info: $ ./Scriptname --version (or -v)
> #   3.) to get doc info:     $ ./Scriptname --doc
> #   4.) to run task 2:       $ GLOBAL_VARNAME="value"... \
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd command_name
> #   4.1) command: a         $ [COMMAND_LINE_OPTIONS=""] && [SEPARATOR=""] \
> #        (SED append)         && (ADDRESS_RANGE="N,M || M" || \
> #                                 REGEX_RANGE="/reg_from/,/reg_to/ || /reg/") \
> #                             && COMMAND_OPTIONS="append_text" \  
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd a
> #   4.2) command: i         $ [COMMAND_LINE_OPTIONS=""] && [SEPARATOR=""] \
> #        (SED insert)         && (ADDRESS_RANGE="N,M || M" || \
> #                                  REGEX_RANGE="/reg_from/,/reg_to/ || /reg/") \ 
> #                             && COMMAND_OPTIONS="insert_text" \ 
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd i
> #   4.3) command: d         $ [COMMAND_LINE_OPTIONS=""] && [SEPARATOR=""] \
> #        (SED delete)          && ((ADDRESS_RANGE="N,M || M" && \
> #                                   [REGEX_RANGE="/reg_from/,/reg_to/ || /reg/"]) || \
> #                                  ([ADDRESS_RANGE="N,M || M"] && \
> #                                   REGEX_RANGE="/reg_from/,/reg_to/ || /reg/")) \   
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd d
> #   4.4) command: =         $ [COMMAND_LINE_OPTIONS=""] && [SEPARATOR=""] \
> #        (SED print line num)  && ((ADDRESS_RANGE="N,M || M" && \
> #                                   [REGEX_RANGE="/reg_from/,/reg_to/ || /reg/"]) || \
> #                                  ([ADDRESS_RANGE="N,M || M"] && \
> #                                   REGEX_RANGE="/reg_from/,/reg_to/ || /reg/")) \   
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd =
> #   4.5) command: p         $ [COMMAND_LINE_OPTIONS=""] && [SEPARATOR=""] \
> #        (SED print lines)     && ((ADDRESS_RANGE="N,M || M" && \
> #                                   [REGEX_RANGE="/reg_from/,/reg_to/ || /reg/"]) || \
> #                                  ([ADDRESS_RANGE="N,M || M"] && \ 
> #                                   REGEX_RANGE="/reg_from/,/reg_to/ || /reg/")) \   
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd p
> #   4.6) command: s         $ [COMMAND_LINE_OPTIONS=""] && [SEPARATOR=""] \
> #        (SED substitute)      && ((ADDRESS_RANGE="N,M || M" && \
> #                                   [REGEX_RANGE="/reg_from/,/reg_to/ || /reg/"]) || \
> #                                  ([ADDRESS_RANGE="N,M || M"] && \
> #                                   REGEX_RANGE="/reg_from/,/reg_to/ || /reg/")) \   
> #                              && COMMAND_OPTIONS="none || g || c || gc" \
> #                                   SUBSTITUTE_SEARCH="reg_search" 
> #                                   SUBSTITUTE_REPLACE="text_replace"
> #                                ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd s
> #   4.7) command: a_url      $ APPENDURL="my_new_Wiki_page_URL" \
> #        (append url)            ./Scriptname \
> #                                  --task Task_2_{ home_md || readme_md } \
> #                                  --cmd a_url
> #   5.) to run other tasks:  get a complete task list with --help option
> #   5.1)  pattern:           $ ./Scriptname --task Task_1_ { _3_, _4_ }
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
>     Version: 2.0.0
>     Date:    01.Dez.2018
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
> generate_doc() { # this function is called from doc() and ihelp()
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
>   #    --help  # this calls the function ihelp() which then calls this
>   #              function.
>   #
>   # How it works:
>   #  The code in this function parses through this whole script and prints
>   #  each text, for which it finds the two markers doc._begin and doc._end
>   #  for the doc() and the two markers help._begin and help._end for the help()
>   #  (on a side note: the dot in (help._ instead of help_) is necessary so that 
>   #  the line above and below is not printed by this function)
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
>   # line 8-15: BEGIN block, to do those tasks before the file is read
>   # line 16-17: filters applied on every line in the files 
>   #             (these take only bash variables or match() must be used.)
>   # line 18-24: BODY block, to do those tasks for every line in the file
>   # line 25-27: END block, to do those task after the file is read
>   # line 28: single quote to end the AWK program
>   #          and the file name, to which to apply the AWK program
>   # Remarks: 1. bash variable as well as command line variables can be 
>   #             fed into AWK. 
>   #          2. use a backslash at the end of each line for the options in
>   #             line 2-6
>   #          3. within a string use the backslash for special characters
>   #          4. try to make one statement per line and end it with a
>   #             semicolon. Backslash to cut a statement into two lines 
>   #             works, but bash sytax check might complain.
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
>   #     -t and --task             to start script at a particular task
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
>   unset START_AT_TASK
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
>       # This is a flag type option. Will catch either -v or --version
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
>       # Also a flag type option. Will catch --help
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
>       # Also a flag type option. Will catch --doc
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
>       # global variable is used in function main()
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
> ask_user() { # this function is called from all user defined functions
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # ask_user(): For user interaction
>   #
>   # Purpose:
>   #   Ask user whether he wants to:
>   #     Apply the task:           go to next line and apply the task
>   #     Return function:          calls the return statement
>   #     Continue loop with next:  go directly to next file or repo  
>   #     Break:                    leave the loop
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
> script_sourced_or_executed() { # this function is called from main()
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
> 
> # ** SOURCED SCRIPS **
> # -----------------------------------------------------------------------------
> # shellcheck disable=SC1091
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
> #           sed_in_files_md():        make substituion
> #           git_status_dirlist():     apply git status to directory list
> #           git_add_dirlist():        apply git add . to directory list
> #           git_commit_dirlist():     apply git commit to directory list
> #           git_push_dirlist():       apply git push to directory list
> #           git_all_steps_dirlist():  apply all git steps
> #           main():                   main function
> # -----------------------------------------------------------------------------
> #doc_end-----------------------------------------------------------------------
> [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:function definitions" 
> # -----------------------------------------------------------------------------
> #==============================================================================
> 
> 
> # ** GLOBAL VARIABLES **
> # -----------------------------------------------------------------------------
> 
> 
> # ** FUNCTIONS **
> # -----------------------------------------------------------------------------
> 
> 
> load_file_vars() { # this function is called from main()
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
>   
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
> check_filelist(){ # this function is called from main()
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
> check_dirlist() { # this function is called from main()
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
> sed_in_files_md() { # this function is called from main()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # sed_in_files_md(): For Task II and Task III
>   # Purpose:
>   #   1) I use it to loop through all README.md and Home.md files
>   #      make a backup of each file and call one of two funcions:
>   #   2) If the function sed_wrapper() is called in a loop, each file will
>   #      be edited by SED. Available SED commands are delete, append, insert,
>   #      print line, print line numbers, or substitute with respect to  one 
>   #      or more filters applied.
>   #   3) If the function sed_append_url() is called, a new GitHub Wiki 
>   #      page URL referece is appended to all Home.md and README.md files.
>   # Arguments:
>   #   $1    file; the input file to read from; will be overwritten by $2
>   #   $2    backup directory for all your files
>   #   $3    commandLineOptions; SED Options; see "$ sed --help";
>   #                           -E is hard coded here 
>   #                           e.g. use -n with command 'p' or command '='
>   #   $4    separator"; use it, if your strings contain many "/"
>   #   $5    addressRange; either "N_from,M_to" or "M"
>   #   $6    regexPattern; either "/reg_from/,/reg_to/" or "/reg/"
>   #   $7    commandOptions "for a,i:'TEXT' to add; for s: 'g' or '' "
>   #   ${8}  substituteSearch; reg
>   #   ${9}  substituteReplace; text
>   #   ${10} new wiki page url to append
>   #  
>   #-----------------------------------------------------------------------------
>   # SED
>   # ===
>   # 1.) command line call:
>   #   sed -options 'command' file
>   #   sed -options 'command' < infile > outfile
>   #   sed -options 'command1; command2' file
>   # 2.) options:
>   #   -n do not print buffer/file
>   #   -i apply/print to file
>   #   -E or -r extended Regex also for GNU (-E for POSIX portability)
>   # 3.a) commands for search and print, delete, append, insert:
>   #   N,M[!]p  or Np                  print OR [not] line(s)
>   #   /pattern/[!]p                   print or [not] pattern(s)
>   #   /pattern1/,/pattern2/[!]p       print or [not] between patterns
>   #   N,M[!]d  or  Nd                 delete OR [not] line(s) 
>   #   /pattern/[!]d                   delete OR [not] pattern(s)
>   #   /pattern1/,/pattern2/[!]d       delete OR [not] between patterns
>   #   N,M[!]a Text  or Na Text        append Text OR [not] to lines(s) 
>   #   /pattern/[!]a Text              append Text OR [not] to pattern
>   #   /pattern1/,/pattern2/[!]a Text  append Text OR [not] between patterns
>   #   N,M[!]i Text  or Ni Text        insert Text OR [not] to line(s) 
>   #   /pattern/[!]i Text              insert Text OR [not] to pattern
>   #   /pattern1/,/pattern2/[!]i Text  insert Text OR [not] between patterns
>   #   /pattern/=                      print line numbers
>   # 3.b) command list
>   #   { ; }                           list of commands colon separated
>   #   {p;q}                           Example: print first (p) and quit (q)
>   #   {/pattern/{ ; }}                nested with pattern
>   # 3.b) command for search and replace on lines where pattern matches
>   #   Index,/pattern/s/search/replace/sr_options
>   #   Index
>   #   0              apply only to first match
>   #   sr_options
>   #   g              apply to all search instances
>   #   n              apply only to nth search instance
>   #   p              print only replaced lines
>   #   w file         print to file
>   # 4.a) Range before search pattern, then enclose pattern search in {}
>   #   N,M{/pattern/}
>   # 4.b) Examples: only search in range of line number 300 to end (\$) 
>   #   print (p) first and quit (q). Expressions in nested { { }}
>   #   Escape characters with special meaning like $.
>   #   300,\${/pattern/{p;q;}}
>   # 4.c) Examples: apply only to first match
>   #   -n '/RE/{p;q;}' file       # print only the first match
>   #   '0,/RE/{//d;}' file        # delete only the first match
>   #   '0,/RE/s//to_that/' file   # change only the first match
>   # 4.d) Examples: regex goups
>   #   search and replace only last occurence of search pattern in line
>   #   \1: print content of first braces
>   #   \2: print content of second braces
>   #   sed -r 's/(.*)search/\1replace/'
>   #   sed -r 's/(.*)search(.*)/\1replace\2/
>   #
>   # sort
>   # ====
>   # -r reverse the result 1,2,3 -> 3,2,1
>   # -n string numerical value
>   # -o write to file
>   # -u unique
>   #
>   # GREP
>   # ====
>   # grep options "pattern" file(s)       # apply grep to file(s), directorie(s)
>   # echo string | grep options "pattern" #apply grep to string
>   # -E: extended Regex (GNU basic is already extended)
>   # -c: count instead of normal ouput
>   # -n: lines number of matches and line
>   # -o: only matching part of line
>   # -v: invert match
>   #
>   # CUT
>   # ===
>   # cut option 'value'
>   # -c character(s)
>   # -f field(s) or column(s)
>   # -d delimiter for characters
>   # -d$ delimiter for \n, \t
>   #
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:sed_in_files_md()"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   echo "entering sed_in_files_md()"
> 
>   # INPUT: arguments
>   local filelist="$1"
>   local dirbak="$2"
>   local commandLineOptions="$3"
>   local separator="$4"
>   local addressRange="$5"
>   local regexRange="$6"
>   local commandOptions="$7"
>   local substituteSearch="$8"
>   local substituteReplace="$9"
>   local appendurl="${10}"
> 
>   # sedScript: holds the instructions applied to each line of the file 
>   local sedScript 
> 
>   # CHECK: input arguments
>   echo "--$LINENO filelist: $filelist"
>   echo "--$LINENO dirbak: $dirbak"
>   echo "--$LINENO commandLineOptions: $commandLineOptions"
>   echo "--$LINENO separator: $separator"
>   echo "--$LINENO addressRange: $addressRange"
>   echo "--$LINENO regexRange: $regexRange"
>   echo "--$LINENO command: $TASK_2_COMMAND"  # set via --cmd & get_options()
>   echo "--$LINENO commandOptions: $commandOptions"
>   echo "--$LINENO substituteSearch: $substituteSearch"
>   echo "--$LINENO substituteReplace: $substituteReplace"
>   echo "--$LINENO appendurl: $appendurl";
> 
>   #CHECK: number of arguments
>   if [[ "$#" -ne 10 ]]; then
>     echo "ERROR: number of arguments: $#; but should be 10"
>     return
>   fi
>   echo "number of arguments: $#"
> 
>   # temporary file: used for sed, and then moved
>   # (if for some reason it still exists, 
>   #  it will be deleted at the end of the function)
>   local filetmp="/tmp/out.tmp.$$"
> 
>   # you may come across a line like the following. Ignore it.
>   #   if [ ! -d "$dirbak" ]; then mkdir -p "$dirbak" || :; fi
>   # the -p flag is doing all that already: it checks whether
>   # the directory exists, if not creates it with all its parent
>   # directories. If it exists it does not complain, just goes on.
>   mkdir -p "$dirbak"
> 
>   # loop through the file list
>   for file in $filelist; do
> 
>     # if $file is a file (-f) and (&&) readable (-r)
>     # do not use depreciated "-a" for and use (&&)
>     if [ -f "$file" ] && [ -r "$file" ]; then
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "next file to apply sed: $file"
>       if ! ask_user 'next_sed' "$LINENO" answer; then
>         echo "exit: $LINENO"; return 1; 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "apply to this file"
>       elif [[ "$answer" == "c" ]]; then echo "cont. with next file"; continue
>       elif [[ "$answer" == "b" ]]; then echo "break this loop"; break
>       elif [[ "$answer" == "t" ]]; then echo "terminate function"; return 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
> 
>       # make a new name with $file: it is a relative path incl. file name. 
>       # cut the string three times to get "formerParentFolder_fileName"
>       local newfilename_intermediate_step="${file%/*}_${file##*/}"
>       local newfilename=${newfilename_intermediate_step##*/}
> 
>       # make a backup copy of $file into $dirbak before anything else.
>       # $file is a relative path with filename.
>       # the $newfilename string we have just created.
>       # if $newfilename already exists  in the filesystem, 
>       # make a backup filename.~1~/~2~/... (--backup=t)
>       /bin/cp --backup=t "$file" "$dirbak/$newfilename"
>       echo "--------------------------------------------------------------"
>       echo "--$LINENO made copy: $newfilename"
>       echo "          (and a backup if the file already existed)"
>       echo "--------------------------------------------------------------"
>       
>       # the value assigned to command line option -c or -cmd
>       # is assigned to global variable $TASK_2_COMMAND
>       case "$TASK_2_COMMAND" in 
>         a|i|d|=|p|s)
>           echo "sed_in_files_md() case: sed_wrapper; a,i,d,=,p,s"
>           if ! sed_wrapper "$file" "$filetmp" \
>             "$commandLineOptions" "$separator" "$addressRange" "$regexRange" \
>             "$TASK_2_COMMAND" "$commandOptions" \
>             "$substituteSearch" "$substituteReplace"; then
>             /bin/rm -v -i $filetmp || true
>             echo "exit: $LINENO"; return 1; 
>           fi
>           ;;
>         a_url)
>           echo "sed_in_files_md() case: sed_append_url(); a_url"
>           if ! sed_append_url "$file" "$filetmp" "$appendurl"; then
>             /bin/rm -v -i $filetmp || true
>             echo "exit: $LINENO"; return 1; 
>           fi
>           ;;
>         *)
>           echo "sed_in_files_md() case: command not available"
>           return 1
>           ;;
>       esac    
> 
>       echo "--------------------------------------------------------------"
>       echo "--$LINENO checked file: $file"
>       echo "          (if you see no diff, no changes were made)";echo
>       echo "--------------------------------------------------------------"
> 
>       # print substitutions with diff
>       echo "--------------------------------------------------------------"
>       diff --color "$file" "$dirbak/$newfilename"
>       echo "--------------------------------------------------------------"
> 
>       # else if $file is not a file or not readable
>     else
>       echo "Error: cannot read $file"
>     fi
> 
>   done
> 
>   # delete temporary file if it not exists (||) then  move on (true)
>   /bin/rm -v -i $filetmp || true
> 
>   # return status of the last statement executed
>   echo "leaving sed_in_files_md()"
>   return 
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> sed_append_url() { # this fuction is called from sed_in_files_md()
>    
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # sed_append_url(): For Task II: 
>   # Purpose: 
>   #   It adds a new Wiki URL reference to the list, which is at the end 
>   #   of the input file. Within this list the right place for the reference is
>   #   found and the new Wiki URL inserted.
>   #   For now, I use it for all my README.md and Home.md GitHub pages.  
>   # Arguments:
>   #   $1:   filename of the file to change:
>   #   $2:   a temporary file $filetmp used for SED to avoid the SED -i option
>   #   $3:   the new URL to append
>   # How it is called:
>   #   It is called from function sed_in_files_md(), which is called inside 
>   #   main() function.
>   # Assumptions about the file structure:
>   #   It searches for two of the three comment strings above the URL reference
>   #   list. They must be there, unaltered and with a newline between it, and
>   #   the first URL entry.
>   # Why is the function so long, what does it check ...
>   #   1.) whether the entry is already there. Then it returns to the calling
>   #       function.
>   #   2.) whether the assigned reference number, which follows strict rules,
>   #       is the highest number. In that case it is added at the end.
>   #   3.) whether there is already at least one Wiki page for that repository.
>   #   3.1) if yes: it searches for the highest reference of those pages,
>   #        increments that value by one and adds the new reference after the
>   #        the last of this group.
>   #   3.2) if no: the new reference gets a number within its repository range
>   #        ending with a 3. Then it is added at the right place.
>   #   4.) whether something went wrong. E.g. if for some reason a search
>   #       did find nothing, when it should have.
>   # How 3.) works in a nutshell:
>   #   It gets the URL of the new Wiki page and a filename of the page, to which
>   #   the URL should be appended. 
>   #   First it extracts the repository from the URL and and then fills this
>   #   information into a pattern. The pattern is used by SED to find all
>   #   matching lines. From those lines, the last one is determined as the place
>   #   to append. Its reference number is extracted. With this information a 
>   #   new reference for the new URL is constructed, which is then appended by a 
>   #   SED append command.
>   #   In case no match is found, a new reference is constructed and the URL
>   #   added to its right place.
>   #   For all extraction tasks GREP -o is applied to a string.
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:sed_append_url()"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   echo "entering sed_append_url()"
> 
>   # INPUT arguments
>   local file="$1"
>   local filetmp="$2"
>   local appendurl="$3"
> 
>   # PATTERN: define line number range to apply SED pattern search
>   # this pattern searches for the comment entries, they must be there.
>   local pat_commentline_1
>   local pat_commentline_2
>   pat_commentline_1="\[\/\/\]: # .*'Code: README.*Home" 
>   pat_commentline_2="\[\/\/\]: # .*all other 'Wiki"
>   echo "pat_commentline_1: $pat_commentline_1" 
>   echo "pat_commentline_2: $pat_commentline_2" 
> 
>   # SED: find pattern and return its line number
>   # now we now in which line the two comments are
>   local linenum_commentline_1
>   local linenum_commentline_2
>   linenum_commentline_1=$(sed -E -n\
>     "/$pat_commentline_1/{=;}" "$file")
>   linenum_commentline_2=$(sed -E -n\
>     "/$pat_commentline_2/{=;}" "$file")
>   echo "linenum_commentline_1: $linenum_commentline_1"
>   echo "linenum_commentline_2: $linenum_commentline_2"
>   
>   # RANGE: create a SED search range.
>   # now we have something like sed_range=(267,\$) twice.
>   local sed_range1
>   local sed_range2
>   sed_range1="$linenum_commentline_1,\$"
>   sed_range2="$linenum_commentline_2,\$"
>   echo "sed_range1: $sed_range1" 
>   echo "sed_range2: $sed_range2" 
>   
>   # PATTERN: define repositories name pattern
>   # all repository names have this pattern
>   local pat_repos="qool-.*-loop"
> 
>   # GREP: extract qool-XXX-loop from string
>   # -o: only print matching part
>   # now we know the repo name e.g. repo_name= qool-markdown-loop
>   local repo_name
>   repo_name=$(echo "$appendurl" | grep -E -o "$pat_repos" )
>   echo "search this repository: $repo_name"
>   
>   # PATTERN: to search for references that already might be there
>   # all URL references follow this pattern
>   local pat_url_ref
>   pat_url_ref="^\[.*github\.com\/qoolixiloop\/$repo_name\/wiki"
>   echo "pattern to search: $pat_url_ref"
> 
>   # SED: now we search in range $sed_range1 with that pattern and 
>   #      print all matching lines into a variable.
>   # -n do not print buffer, /p print
>   local list_repo_url_refs
>   list_repo_url_refs=$(sed -E -n "$sed_range1{/$pat_url_ref/p}" "$file")
>   echo "list_repo_url_refs: $list_repo_url_refs"
>   
>   # SED: now we search in range $sed_range1 with that pattern and 
>   #      print all line numbers of all matching lines into variable
>   # -n do not print buffer, /{=;} output only line numbers
>   local linenum_repo_url_refs
>   linenum_repo_url_refs=$(sed -E -n "$sed_range1{/$pat_url_ref/{=;}}" \
>     "$file")
>   echo "linenum_repo_url_refs: $linenum_repo_url_refs"
>   
>   # ALTERNATIVE: now we check for all the cases 1.) to 4.) described in the
>   #       function description. 
>   # This condition must always be true. 
>   if [[ -n "$list_repo_url_refs"  ]]; then 
>   
>     # ALTERNATIVE: check if URL already exist for that repo
>     #       if yes return to calling function
>     
>     # READARRAY: transform newline separated string into an array
>     local arr_repo_url_refs
>     readarray -t arr_repo_url_refs <<<"$list_repo_url_refs"
>     declare -p arr_repo_url_refs;
> 
>     # LOOP: loop through all URL references of repo
>     local repo_url_ref
>     for repo_url_ref in "${arr_repo_url_refs[@]}"; do
>       
>       echo "repo_url_ref: $repo_url_ref"
>       local pat_repo_url_ref
>       local repo_url
>       pat_repo_url_ref="https://\S*"
>       repo_url=$(echo "$repo_url_ref" | grep -E -o "$pat_repo_url_ref" )
>       
>       echo "repo_url: $repo_url"
>       echo "appendurl: $appendurl"
> 
>       if [[ "$repo_url" == "$appendurl"  ]]; then
>         printf "==================\nURL already exists\n==================\n"
>         return 1
>       fi 
>     
>     done
> 
>     # ALTERNATIVE: $appendurl does not yet exist
>     #       search for highest entry for this repo
> 
>     # TAIL: extract highest line number
>     # $linenum_repo_url_refs is a space separated string
>     # -n: string(s) as numerical values
>     local linenum_max_repo_url_ref
>     linenum_max_repo_url_ref=$(echo "${linenum_repo_url_refs}" | sort -n | tail -1)
>     echo "linenum_max_repo_url_ref: $linenum_max_repo_url_ref"
> 
>     # SED: extract line with that line number
>     # -n do not print buffer, N,p print line
>     local max_repo_url_ref
>     max_repo_url_ref=$(sed -E -n "${linenum_max_repo_url_ref}p" "$file")
>     echo "max_repo_url_ref: $max_repo_url_ref"
> 
>     #PATTERN: url reference and url reference number
>     local pat_url_ref
>     local pat_url_ref_nr
>     pat_url_ref='\[[0-9]{3,4}]:'
>     pat_url_ref_nr='[0-9]{3,4}'
>     
>     # GREP: extract the URL reference number of that line, using GREP -o
>     # beware: break line with backslash and no spaces before and after \
>     local num_max_repo_url_ref
>     num_max_repo_url_ref=$(echo "$max_repo_url_ref" | grep -E -o "$pat_url_ref"\
>       | grep -E -o "$pat_url_ref_nr")
>     echo "num_max_repo_url_ref: $num_max_repo_url_ref"
> 
>     # ARITHMETIC: construct the new reference [1234]: http://...
>     # beware: spaces are part of the syntax, and variables without $
>     local num_new_repo_url_ref
>     num_new_repo_url_ref=$(( num_max_repo_url_ref + 1 ))
>     echo "num_new_repo_url_ref: $num_new_repo_url_ref"
>     local new_repo_url_ref
>     new_repo_url_ref="[$num_new_repo_url_ref]: $appendurl"
>     echo "new_repo_url_ref: $new_repo_url_ref"
> 
>     # CUT SUBSTRING: ${string_varible: pos_from : length_to_the_right}
>     #      cut out a substring
>     # beware: as always in Bash, spaces are part of the syntax
>     local num_last_digit
>     num_last_digit=${num_max_repo_url_ref: -1 : 1}
>     echo "num_last_digit: $num_last_digit"
> 
>     # ALTERNATIVE: find out if last digit of num_max_repo_url_ref is a 2
>     #       that means it only has a README.md and a Home.md page
>     if  (( "$num_last_digit" == 2 )); then
> 
>       # ARITHMETIC: line of first url reference
>       local num_iter_line_file
>       num_iter_line_file=$(( linenum_commentline_2 + 2 ))
>       
>       # WC: nr of line in the file: also grep -c '' $file
>       local num_lines_file
>       num_lines_file=$(wc -l < "$file")
>       echo "nr of lines in file: $num_lines_file"
>       
>       # LOOP,ARITHMETIC: find the place to insert the $new_repo_url_ref
>       while (( num_iter_line_file <= num_lines_file )); do 
>         
>         # SED: get line of file
>         local line_file
>         line_file=$(sed -E -n "${num_iter_line_file}p" "$file")
>         echo "line_file: $line_file"
>         
>         # GREP: get URL reference number of line of file
>         local num_repo_url_ref
>         num_repo_url_ref=$(echo "$line_file" | grep -E -o "$pat_url_ref_nr")
>         echo "num_repo_url_ref: $num_repo_url_ref"
>         
>         #print numbers to shell
>         echo "num_new_repo_url_ref: $num_new_repo_url_ref"
>         echo "num_iter_line_file: $num_iter_line_file"
>         echo "num_lines_file: $num_lines_file"
>         
>         # ALTERNATIVE: last entry reached.
>         #       test if num_repo_url_ref empty, 
>         #       that means $num_new_repo_url_ref is the overall highest number
>         #       then insert the $new_repo_url_ref and break loop 
>         if [[ -z $num_repo_url_ref  ]]; then
> 
>           echo "reached last line, num_iter_line_file: $num_iter_line_file"
> 
>           # SED: place found to insert  
>           # command: $i $text to $file at line $N
>           # write to $filetmp 
>           # at end of function move that file to $file (overwrite)
>           # in order to avoid inline editing by writing into $filetmp
>           # beware: sed -n will copy an empty buffer to the file. 
>           #         don't use it here.
>           local N="$num_iter_line_file"
>           local cmd="i"
>           local text="$new_repo_url_ref"
>           local cmd="${N}${cmd} $text"
>           echo "cmd: $cmd"
>           sed -E "$cmd" "$file" >  "$filetmp"
>           
>           break;
> 
>         fi
> 
>         # ALTERNATIVE: not yet at the end of file
>         #       not yet found line to insert, move on
> 
>         # ARITHMETIC: compare the numbers
>         if (( num_new_repo_url_ref > num_repo_url_ref )); then
>          
>           echo "not yet, num_iter_line_file: $num_iter_line_file"
>        
>         else  
>           
>         # ALTERNATIVE: $num_new_repo_url_ref is lower than $num_repo_url_ref
>         #       insert it here, break the loop
> 
>           echo "found line, num_iter_line_file: $num_iter_line_file"
> 
>           # SED: place found to insert  
>           # command: $i $text to $file at line $N
>           # write to $filetmp and move that file to $file (overwrite)
>           # to avoid inline editing by writing into $filetmp
>           # beware: sed -n will copy an empty buffer to the file. 
>           #         don't use it here.
>           local N="$num_iter_line_file"
>           local cmd="i"
>           local text="$new_repo_url_ref"
>           local cmd="${N}${cmd} $text"
>           echo "cmd: $cmd"
>           sed -E "$cmd" "$file" >  "$filetmp"
>           
>           break;
> 
>         fi
>         
>         # ARITHMETIC: increase line iterator for loop
>         num_iter_line_file=$(( num_iter_line_file + 1 ))
> 
>       done
> 
>     # ALTERNATIVE: $num_max_repo_url_ref is greater than 2
>     #       that means it has additional Wiki pages
>     #       just jump to that line number and append $new_repo_url_ref
> 
>     elif (( "$num_last_digit" > 2 )); then 
>       
>       echo "num_last digit > 2"
>       
>       # SED: command $a $text to $file at line $N
>       # write to $filetmp and move that file to $file (overwrite)
>       # to avoid inline editing by writing into $filetmp
>       # beware: sed -n will copy an empty buffer to the file. 
>       #         don't use it here.
>       local N="$linenum_max_repo_url_ref"
>       local cmd="a"
>       local text="$new_repo_url_ref"
>       local cmd="${N}${cmd} $text"
>       echo "cmd:sed -E $cmd"
>       sed -E "$cmd" "$file" >  "$filetmp"
> 
>     # ALTERNATIVE: $num_last_digit < 2
>     #       this means there is a README.md or Home.md missing
>     #       or $num_last_digit was erroneously extracted  
>     else
> 
>       echo "someting went wrong"
>    
>     fi
>     
>     #DIFF: show differences before and after
>     diff "$file" "$filetmp"
>     
>     #MV: move/ overwrite $file with $filetmp
>     mv "$filetmp" "$file"
> 
>   # ALTERNATIVE: $list_repo_url_refs is empty
>   #       this means no Wiki pages found, 
>   #       also README.md and Home.md are missing
>   #       or $list_repo_url_refs was erroneously extracted
>   else
>     echo "no matches found. something went wrong."
>   fi
>   
>   # return status of the last statement executed
>   echo "leaving sed_append_url"
>   return 
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> sed_wrapper() { # this function is called from sed_in_files_md()
> 
>   #============================================================================
>   #doc_begin; help_begin-------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # sed_wrapper(): For Task II: 
>   # Purpose: 
>   #   A wrapper with predefined SED strings.
>   #   Serves as a reminder of the syntax for the different SED Commands
>   #
>   # Arguments:
>   #  There are a lot of input arguments, and they must all be passed at the 
>   #  right position, for the function to work. Not used arguments are passed
>   #  as an own separate empty string "". Because I only use the function
>   #  programmatically, this is rather an advantage than a disadvantage.
>   #   $1: file; the input file to read from; will be overwritten by $2
>   #   $2  filetmp; the output file to write to; overwrites $1
>   #   $3  commandLineOptions; SED Options; see "$ sed --help";
>   #                           -E is hard coded here 
>   #                           e.g. use -n with command 'p' or command '='
>   #   $4  separator"; use it, if your strings contain many "/"
>   #   $5  addressRange; either "N_from,M_to" or "M"
>   #   $6  regexPattern; either "/reg_from/,/reg_to/" or "/reg/"
>   #   $7  command; one of "a, i, d, p, =, s" (see "$ man sed" for a list)
>   #   $8  commandOptions "for a,i:'TEXT' to add; for s: 'g' or '' "
>   #   ${9} substituteSearch; reg
>   #   ${10} substituteReplace; text
>   # 
>   # SED: Usage
>   #  SED -E sedOptions sedScript <inputfile >outputFile
>   #
>   # REGEX Extended 
>   #   1.)  use sedOption -E (set here by default) 
>   #   2.)  Literal vs Special meaning  of characters and digits
>   #   2.1) Escape "\" rules of extended Regex:
>   #          a-z, A-Z, 0-9: all have literal meaning unescaped
>   #          \a-\z, \A-\Z : some have special meaning escaped
>   #          \specialCharacters: all have literal meaning escaped
>   #         specialCharacters: some have special meaning unescaped 
>   #   2.2) additional escape "\" rules of SED specific special characters:
>   #          ": used to build the command string -> must be escaped everywhere
>   #          /: used to separate command strings -> must be escaped everywhere
>   #             or use a new separator, e.g. | or #
>   #          ': must not be escaped
>   #
>   # Source to learn SED
>   #   $ info sed  ("$ man sed", and "$ sed --help" are just summaries)
>   #
>   # In a nutshell, how SED work
>   #   Because Regex as well as SED commands and options are single characters,
>   #   digits or symbols, they are not easy to read, but extremly compact and
>   #   short in size.
>   #   By default SED reads a file line by line, and applies the whole sedScript
>   #   to one line at a time. This is called a cycle. But the default behaviour 
>   #   can be changed by certain commands. It is even possible to read a whole
>   #   file without ever ending one cycle.
>   #   SED has two buffers, called pattern space and holding space.
>   #   The pattern space is a one line buffer, where the whole sedScript is 
>   #   applied for each line of the file. Before a new line is read, this 
>   #   buffer is emptied. 
>   #   The holding space is a multi line buffer. It gets it's input
>   #   from the pattern space buffer. 
>   #   Because there is a mechanism to switch the content of the two buffers, 
>   #   the pattern space buffer can actually hold several lines of a file, 
>   #   to which the whole sedScript is applied in one cycle. 
>   #   There is also a mechanism to jump to labels within the sedScript, 
>   #   which can be used to skip certain commands of the sedScript, similar to 
>   #   the goto command in certain languages. 
>   #   SED has no if-else statments, but it has a mechanism to determine lines, 
>   #   to which the commands of the sedScript shall be applied. 
>   #   This is either a "line number from,line number to" range, 
>   #   a "regex from,regex to" range, or just a regex. 
>   #   For certain commands, like substitute "s" or delete "d", it is even
>   #   possible to define both a line number and a regex range.
>   # ---------------------------------------------------------------------------
>   #doc_end; help_end-----------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:sed_wrapper()"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   echo "entering sed_wrapper()"
> 
>   # INPUT: arguments
>   local file="$1"
>   local filetmp="$2"
>   local commandLineOptions="$3"
>   local separator="$4"
>   local addressRange="$5"
>   local regexRange="$6"
>   local command="$7"
>   local commandOptions="$8"
>   local substituteSearch="$9"
>   local substituteReplace="${10}"
> 
>   # sedScript: holds the instructions applied to each line of the file 
>   local sedScript 
> 
>   # CHECK: input arguments
>   echo "file: $file"
>   echo "filetmp: $filetmp"
>   echo "commandLineOptions: $commandLineOptions"
>   echo "separator: $separator"
>   echo "addressRange: $addressRange"
>   echo "regexRange: $regexRange"
>   echo "command: $command"
>   echo "commandOptions: $commandOptions"
>   echo "substituteSearch: $substituteSearch"
>   echo "substituteReplace: $substituteReplace"
> 
> 
>   #CHECK: number of arguments
>   if [[ "$#" -ne 10 ]]; then
>     echo "ERROR: number of arguments: $#; but should be 10"
>     return
>   fi
>   echo "number of arguments: $#"
> 
>   #EMPTY: empty the file to write to 
>   if [[ -n "$filetmp" ]]; then 
>     echo "---------------------EMPTY begin------------------------------------"
>     true > "$filetmp"
>     echo "---------------------EMPTY end--------------------------------------"
>   fi
> 
> 
>   echo "---------------------BUILD_SED_SCIPT begin-----------------------"
>   # Depending on the command used, the SedScript can have different forms:
>   #
>   #   [addressRange] {command  [commandOptions]; command [commandOptions]; ...}
>   #   [regexRange] {command [commandOptions]; command [commandOptions]; ...}
>   # ---------------------------------------------------------------------------
>   # apply default separator, if argument is empty
>   if [[ -z "$separator" ]]; then
>     sep="/"
>   else
>     sep="$separator"
>   fi
> 
>   case "$command" in
>     a)
>       echo "command: a"
>       if [[ -n "$addressRange" ]]; then
>         sedScript="${addressRange}a $commandOptions"
>       elif [[ -n "$regexRange" ]]; then
>         sedScript="${regexRange}a $commandOptions"
>       else
>         echo "wrong application of command a"
>       fi
>       ;;
>     i)
>       echo "command: i"
>       if [[ -n "$addressRange" ]]; then
>         sedScript="${addressRange}i $commandOptions"
>       elif [[ -n "$regexRange" ]]; then
>         sedScript="${regexRange}i $commandOptions"
>       else
>         echo "wrong application of command i"
>       fi
>       ;;
>     d)
>       echo "command: d"
>       if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
>         sedScript="${addressRange}{${regexRange}d}"
>       elif [[ -n "$addressRange" ]]; then
>         sedScript="${addressRange}d $commandOptions"
>       elif [[ -n "$regexRange" ]]; then
>         sedScript="${regexRange}d $commandOptions"
>       else
>         echo "wrong application of command d"
>       fi
>       ;;
>     =)
>       echo "command: ="
>       if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
>         sedScript="${addressRange}{${regexRange}=}"
>       elif [[ -n "$addressRange" ]]; then
>         sedScript="${addressRange}= $commandOptions"
>       elif [[ -n "$regexRange" ]]; then
>         sedScript="${regexRange}= $commandOptions"
>       else
>         echo "wrong application of command ="
>       fi
>       ;;
>     p)
>       echo "command: p"
>       if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
>         sedScript="${addressRange}{${regexRange}p}"
>       elif [[ -n "$addressRange" ]]; then
>         sedScript="${addressRange}p $commandOptions"
>       elif [[ -n "$regexRange" ]]; then
>         sedScript="${regexRange}p $commandOptions"
>       else
>         echo "wrong application of command p"
>       fi
>       ;;
>     s)
>       echo "command: s"
>       if [[ -n "$substituteSearch" ]] && [[ -n "$substituteReplace" ]]; then
>         if [[ -n "$addressRange" ]] && [[ -n "$regexRange" ]]; then
>           sedScript="${addressRange}{${regexRange}\
>             s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
>             ${commandOptions}}"
>         elif [[ -n "$addressRange" ]]; then
>           sedScript="${addressRange}\
>             {s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
>               ${commandOptions}}"
>         elif [[ -n "$regexRange" ]]; then
>           sedScript="${regexRange}\
>             {s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
>               ${commandOptions}}"
>         else
>           sedScript="\
>             {s${sep}${substituteSearch}${sep}${substituteReplace}${sep}\
>               ${commandOptions}}"
>         fi
>       else
>         echo "wrong application of command s"
>         echo "substituteSearch: $substituteSearch\ 
>           substituteReplace: $substituteReplace"
>       fi
>       ;;
>   esac
>   
>   echo "sedScript: $sedScript"
>   echo "---------------------BUILD_SCRIPT end---------------------------------"
> 
>   # user interaction: 
>   # if the function returns 1, do exit function with return 1
>   # if user answer a, c, b, t act accordingly
>   # answer is passed as a reference not a value! $answer won't work out
>   local answer="the answer will be stored here"
>   echo "--------------------------------------------------------------"
>   echo ">>> do you want to apply to file (a) or shell (c,b) or terminate (t)?"
>   if ! ask_user "next_sed" "$LINENO" answer; then
>     echo "exit: $LINENO"; return 1; 
>   fi
>   case "$answer" in
>     t)
>       echo "t: terminate function" 
>       return 1
>       ;;
>     a)
>       echo "a: apply to this file"
>       
>       echo "---------------------SED begin------------------------------------"
>       local o
>       if [[ -n "$commandLineOptions" ]]; then
>         echo "sed_1"
>         o=$(sed -E "$commandLineOptions" -e "$sedScript" <"$file" >"$filetmp") 
>       else
>         echo "sed_2"
>         o=$(sed -E -e "$sedScript" <"$file" >"$filetmp")
>       fi
>       echo "---------------------SED end--------------------------------------"
>       
>       #SED OUTPUT
>       echo "------------------SED OUTPUT begin-------------------------------"
>       echo "$o"
>       echo "------------------SED OUTPUT end---------------------------------"
>         
>       #DIFF: show differences before and after
>       echo "---------------------DIFF begin-------------------------------"
>       diff -u --color "$file" "$filetmp"
>       echo "---------------------DIFF end---------------------------------"
> 
>       # Do never apply to .md files with command p or =
>       if [[ "$command" == "p" ]] || [[ "$command" == "=" ]]; then
>           echo "print commands 'p' and '=' shall never affect my '.md' files"
>           echo "leaving sed_wrapper() and move on to next file"
> 
>       else
>         
>         #SED OUTPUT
>         echo "------------------SED OUTPUT begin-------------------------------"
>         echo "$o"
>         echo "------------------SED OUTPUT end---------------------------------"
>         
>         #DIFF: show differences before and after
>         echo "---------------------DIFF begin-------------------------------"
>         diff -u --color "$file" "$filetmp"
>         echo "---------------------DIFF end---------------------------------"
> 
>         # user interaction: 
>         # if the function returns 1, do exit function with return 1
>         # if user answer a, c, b, t act accordingly
>         # answer is passed as a reference not a value! $answer won't work out
>         local answer="the answer will be stored here"
>         echo "--------------------------------------------------------------"
>         echo ">>> change file (a), skip (b,c,t)"
>         if ! ask_user "mv  filetmp to file?" "$LINENO" answer; then
>           echo "exit: $LINENO"; return 1; 
>         fi
>         if [[ $answer == "a" ]]; then 
>           #MV: move/ overwrite $file with $filetmp
>           echo "---------------------MV begin---------------------------------"
>           mv "$filetmp" "$file"
>           echo "---------------------MV begin---------------------------------"
>         else
>           echo "changes not applied to file"
>         fi
>       fi
>       ;;
>     b|c)
>       echo "b,c: just output to shell"
>       echo "---------------------SED begin------------------------------------"
>       if [[ -n "$commandLineOptions" ]]; then
>         echo "sed_3"
>         sed -E "$commandLineOptions" -e "$sedScript" <"$file" 
>       else
>         echo "sed_4"
>         sed -E -e "$sedScript" <"$file"
>       fi
>       echo "---------------------SED end--------------------------------------"
>       ;;
>     *)
>       echo "sth. went wrong, leave sed_wrapper() and move on to next file"
>       ;;
>   esac
> 
> }
> # -----------------------------------------------------------------------------
> 
> 
> git_diff_head_dirlist() { # this function is called from sed_in_files_md()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # git_diff_head_dirlist(): For Task III
>   # Purpose:
>   #   apply git status to all your directories
>   #   it uses the shell function 
>   #     $ git status
>   # Arguments:
>   #   $1:   list of all directories to apply the job
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:git_status_dirlst()"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # input arguments
>   local dirlist="$1"
>   local pwd_script="$2"
> 
>   # loop through the list of directories
>   for directory in $dirlist; do
> 
>     # if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     [ -e "$directory" ] || continue
> 
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo "next repository to apply git diff HEAD: $directory"
>     if ! ask_user 'next_git_status' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1; 
>     fi
>     if [[ "$answer" == "a" ]]; then echo "apply to this file"
>     elif [[ "$answer" == "c" ]]; then echo "cont. with next file"; continue
>     elif [[ "$answer" == "b" ]]; then echo "break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo "terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
> 
>     # move to local repository, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$directory"  || return 1
> 
>     # show status
>     echo "--------------------------------------------------------------"
>     echo "$directory"
>     echo "--------------------------------------------------------------"
>     /usr/bin/git diff HEAD
> 
>     # move to local script path, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$pwd_script"  || return 1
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
> git_status_dirlist() { # this function is called from sed_in_files_md()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # git_status_dirlist(): For Task III
>   # Purpose:
>   #   apply git status to all your directories
>   #   it uses the shell function 
>   #     $ git status
>   # Arguments:
>   #   $1:   list of all directories to apply the job
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:git_status_dirlst()"
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # input arguments
>   local dirlist="$1"
>   local pwd_script="$2"
> 
>   # loop through the list of directories
>   for directory in $dirlist; do
> 
>     # if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     [ -e "$directory" ] || continue
> 
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo "next repository to apply git status: $directory"
>     if ! ask_user 'next_git_status' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1; 
>     fi
>     if [[ "$answer" == "a" ]]; then echo "apply to this file"
>     elif [[ "$answer" == "c" ]]; then echo "cont. with next file"; continue
>     elif [[ "$answer" == "b" ]]; then echo "break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo "terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
> 
>     # move to local repository, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$directory"  || return 1
> 
>     # show status
>     echo "--------------------------------------------------------------"
>     echo "$directory"
>     echo "--------------------------------------------------------------"
>     /usr/bin/git status
> 
>     # move to local script path, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$pwd_script"  || return 1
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
> git_add_dirlist() { # this function is called from sed_in_files_md()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # git_add_dirlist(): For Task III
>   # Purpose:
>   #   apply git add . to all your directories
>   #   it uses the shell function 
>   #     $ git add .
>   # Arguments:
>   #   $1:   list of all directories to apply the job
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:load_file_vars()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # input arguments
>   local dirlist="$1"
>   local pwd_script="$2"
> 
>   #loop through list of directories
>   for directory in $dirlist; do
> 
>     # if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     [ -e "$directory" ] || continue
> 
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo "next repository to apply git add: $directory"
>     if ! ask_user 'next_git_add' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1; 
>     fi
>     if [[ "$answer" == "a" ]]; then echo "apply to this file"
>     elif [[ "$answer" == "c" ]]; then echo "cont. with next file"; continue
>     elif [[ "$answer" == "b" ]]; then echo "break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo "terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
> 
>     # move to local repository, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$directory"  || return 1
> 
>     # add changes and new files to local stash
>     echo "--------------------------------------------------------------"
>     echo "$directory"
>     echo "--------------------------------------------------------------"
>     /usr/bin/git add .
> 
>     # move to local script path, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$pwd_script"  || return 1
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
> git_commit_dirlist(){ # this function is called from sed_in_files_md()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # git_commit_dirlist(): For Task III
>   # Purpose:
>   #   apply git commit to all your directories
>   #   it uses the shell function 
>   #     $ timestamp date
>   #     $ git commit -m "batch run at $timestamp"
>   # Arguments:
>   #   $1:   list of all directories to apply the job
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:load_file_vars()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
>  
>   # input arguments
>   local dirlist="$1"
>   local pwd_script="$2"
>   local message="$3"
>   
>   # loop through directory list
>   for directory in $dirlist; do
> 
>     # if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     [ -e "$directory" ] || continue
> 
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo "next repository to apply git commit: $directory"
>     if ! ask_user 'next_git_commit' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1; 
>     fi
>     if [[ "$answer" == "a" ]]; then echo "apply to this file"
>     elif [[ "$answer" == "c" ]]; then echo "cont. with next file"; continue
>     elif [[ "$answer" == "b" ]]; then echo "break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo "terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
> 
>     # move to local repository, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$directory"  || return 1
> 
>     # execute task: commit with message (m)
>     echo "--------------------------------------------------------------"
>     echo "$directory"
>     echo "--------------------------------------------------------------"
>     /usr/bin/git commit -m "$message"
> 
>     # move to local script path, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$pwd_script"  || return 1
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
> git_push_dirlist(){ # this function is called from sed_in_files_md()
> 
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # git_push_dirlist(): For Task III
>   # Purpose:
>   #   apply git push to all your directories
>   #   it uses the shell function 
>   #     $ git push
>   # Arguments:
>   #   $1:   list of all directories to apply the job
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:load_file_vars()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # input arguments
>   local dirlist="$1"
>   local pwd_script="$2"
> 
>   # loop through directory list
>   for directory in $dirlist; do
> 
>     # if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     [ -e "$directory" ] || continue
> 
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo "next repository to apply git commit: $directory"
>     if ! ask_user 'next_git_push' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1; 
>     fi
>     if [[ "$answer" == "a" ]]; then echo "apply to this file"
>     elif [[ "$answer" == "c" ]]; then echo "cont. with next file"; continue
>     elif [[ "$answer" == "b" ]]; then echo "break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo "terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
> 
>     # move to local repository, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$directory"  || return 1
> 
>     # push from local to remote repository on GitHub
>     echo "--------------------------------------------------------------"
>     echo "$directory"
>     echo "--------------------------------------------------------------"
>     /usr/bin/git push
> 
>     # move to local script path, or if it fails
>     # return 1 to indicate that the script shall terminate
>     cd "$pwd_script"  || return 1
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
> git_all_steps_dirlist() { # this function is called from sed_in_files_md()
>  
>   #============================================================================
>   #doc_begin-------------------------------------------------------------------
>   # ---------------------------------------------------------------------------
>   # git_all_steps_dirlist(): For Task IV
>   # Purpose:
>   #   apply git status, add, commit, push to one repository after another,
>   #     for all your directories. It uses the shell function
>   #     $ git status
>   #     $ git add .
>   #     $ git commit --reedit-message=HEAD   # OR
>   #     $ git commit -m "some default message"
>   #     $ git push
>   #
>   # From git commit --help
>   #   --reuse-message=<commit>
>   #     Take an existing commit object, and reuse the log message and the authorship 
>   #     information (including the timestamp) when creating the commit.
>   #   --reedit-message=<commit>
>   #     Like --reuse-message but editor is invoked, so that the user can further
>   #     edit the commit message.
>   #
>   # Arguments:
>   #   $1:   list of all directories to apply the job
>   #   $2:   parent path of all direcories, where this script is.
>   #   $3:   default message to commit
>   # ---------------------------------------------------------------------------
>   #doc_end---------------------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:load_file_vars()" 
>   # ---------------------------------------------------------------------------
>   #============================================================================
> 
>   # input arguments
>   local dirlist="$1"
>   local pwd_script="$2"
>   local message="$3"
>   echo "--------------------------------------------------------------"
>   echo "enter function: git_all_steps_dirlist()"
>   echo "message: $message"
>   echo "--------------------------------------------------------------"
> 
>   # loop through directory list
>   for directory in $dirlist; do
>     
>     # 1.) move to local script path, or if it fails
>     # return 1 to indicate that the script shall terminate
>     if ! cd "$pwd_script"; then
>       echo "couldn't cd to pwd_script"; return 1
>     fi
> 
>     # 2.) if $directory exists (-e) go on
>     # otherwise continue with next directory in $dirlist
>     if ! [ -e "$directory" ]; then
>       echo "dir doesn't exist, go to next"; continue
>     fi
> 
>     # 3.) move to local repository, or if it fails
>     # return 1 to indicate that the script shall terminate
>     if ! cd "$directory"; then
>       echo "couldn' change directory"; return 1
>     fi
> 
>     # carry out all steps:
>     # show status
>     # add changes and new files to local stash
>     # commit with message (m) or with HEAD
>     # push from local to remote repository on GitHub
>     echo "--------------------------------------------------------------"
>     echo "$directory"
>     echo "--------------------------------------------------------------"
>     
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo ">> Q: apply git status to repository: $directory ?"
>     if ! ask_user 'git_status' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1
>     fi
>     if [[ "$answer" == "a" ]]; then echo ">> Ok, apply to this repo"
>     elif [[ "$answer" == "c" ]]; then echo ">> cont. with next repo"; continue
>     elif [[ "$answer" == "b" ]]; then echo ">> break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo ">> terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
>     
>     # show git status
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     echo "$directory"
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     /usr/bin/git status
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo ">> Q: apply git add . to repository: $directory ?"
>     if ! ask_user 'git_add_.' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1
>     fi
>     if [[ "$answer" == "a" ]]; then echo ">> Ok, apply to this repo"
>     elif [[ "$answer" == "c" ]]; then echo ">> cont. with next repo"; continue
>     elif [[ "$answer" == "b" ]]; then echo ">> break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo ">> terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
>     
>     # apply git add .
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     echo "$directory"
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     /usr/bin/git add .
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo ">> Q: apply git commit to repository: $directory ?"
>     if ! ask_user 'git_commit' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1
>     fi
>     if [[ "$answer" == "a" ]]; then echo ">> Ok, apply to this repo"
>     elif [[ "$answer" == "c" ]]; then echo ">> cont. with next repo"; continue
>     elif [[ "$answer" == "b" ]]; then echo ">> break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo ">> terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
>     
>     # apply git commit
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     echo "$directory"
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     /usr/bin/git commit -m "$message"
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     
>     # user interaction: 
>     # if the function returns 1, do exit function with return 1
>     # if user answer a, c, b, t act accordingly
>     # answer is passed as a reference not a value! $answer won't work out
>     local answer="the answer will be stored here"
>     echo "--------------------------------------------------------------"
>     echo ">> Q: apply git push to repository: $directory ?"
>     if ! ask_user 'git_push' "$LINENO" answer; then
>       echo "exit: $LINENO"; return 1 
>     fi
>     if [[ "$answer" == "a" ]]; then echo ">> Ok, apply to this repo"
>     elif [[ "$answer" == "c" ]]; then echo ">> cont. with next repo"; continue
>     elif [[ "$answer" == "b" ]]; then echo ">> break this loop"; break
>     elif [[ "$answer" == "t" ]]; then echo ">> terminate function"; return 1
>     else echo "$LINENO : something went wrong"
>     fi
>     echo "--------------------------------------------------------------"
>     
>     # apply git push
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     echo "$directory"
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
>     /usr/bin/git push
>     echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
> 
>   done
>   
>   # return status of the last statement executed
>   echo "leaving function: git_all_steps_dirlist()" 
>   return
>   
> }
> # -----------------------------------------------------------------------------
> 
> 
> function main() { # only function called from this script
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
>   #                   - prints doc, help or version info, if script is executed
>   #                     with ---doc, --help or --version options and exits.
>   #                   - prints debug info if script is run with --debug option
>   #                 $@: passes the command line arguments to the function
>   #                 $?: catches the return status of the last command.
>   #
>   # TODO: adapt the function get_options() to your use case.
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
>   #  Task_1_checkpath:     load file system variables, to check them.
>   #  Task_2_home_md:       apply sed to all Home.md files.
>   #  Task_2_readme_md:     apply sed to all README.md files.
>   #  Task_3_git_repos:     show all repos.
>   #  Task_3_git_diff_head  show diffs between working directory and last commit
>   #  Task_3_git_status:    apply git status to all repos.
>   #  Task_3_git_add:       apply git add . to all repos.
>   #  Task_3_git_commit:    apply git commit to all repos.
>   #  Task_3_git_push:      apply git push to all repos.
>   #  Task_4_git_all_steps: the same as Task_3_... but only one loop per repo.
>   #
>   # TODO: write your own tasks.
>   # ---------------------------------------------------------------------------
>   #doc_end_main; help_end------------------------------------------------------
>   [[ $DEBUG == 'y' ]] && echo "--$LINENO ${BASH_SOURCE[0]}:main()" 
>   # ---------------------------------------------------------------------------
> 
> 
>   case "$START_AT_TASK" in
>     #doc_begin_main----------Task_1_checkpath----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_1_checkpath
>     #   make sure you apply script to direcory qoolixiloopAgithub
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_1_checkpath|t1_checkpath|1_checkpath)
>       # Code 
>       if ! load_file_vars "qoolixiloopAgithub"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_2_home_md?"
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
>       # and leave (;;) or  move on (;&) 
>       ;&
>   
>     #doc_begin_main----------Task_2_home_md------------------------------------
>     # -------------------------------------------------------------------------
>     # Task_2_home_md:
>     #  apply sed to all Home.md files  
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_2_home_md|t2_home_md|2_home_md)
>       # Code 
>       # a.) list of all Home.md files to which you will apply your script
>       local filelist_Home_md="./*-loop.wiki/Home.md"
>       if ! check_filelist "$filelist_Home_md"; then
>         echo "exit: $LINENO"; exit 1
>       fi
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
>       # b.) GLOBAL variable from command line:
>       #shellcheck disable=2153
>       local commandLineOptions="$COMMAND_LINE_OPTIONS"
>       #shellcheck disable=2153
>       local separator="$SEPARATOR"
>       #shellcheck disable=2153
>       local addressRange="$ADDRESS_RANGE"
>       #shellcheck disable=2153
>       local regexRange="$REGEX_RANGE"
>       #shellcheck disable=2153
>       local commandOptions="$COMMAND_OPTIONS"
>       #shellcheck disable=2153
>       local substituteSearch="$SUBSTITUTE_SEARCH"
>       #shellcheck disable=2153
>       local substituteReplace="$SUBSTITUTE_REPLACE"
>       #shellcheck disable=2153
>       local appendurl="$APPENDURL"
>       echo "--$LINENO commandLineOptions: $commandLineOptions"
>       echo "--$LINENO separator: $separator"
>       echo "--$LINENO addressRange: $addressRange"
>       echo "--$LINENO regexRange: $regexRange"
>       echo "--$LINENO commandOptions: $commandOptions"
>       echo "--$LINENO substituteSearch: $substituteSearch"
>       echo "--$LINENO substituteReplace: $substituteReplace"
>       echo "--$LINENO appendurl: $appendurl";
>       
>       # c.) apply sed to filelist_Home_md 
>       #     for each file change the diff will be printed
>       #     after every diff there is a user interaction
>       local dirbak_Home_md=./bak_Home_md/
>       if ! sed_in_files_md "$filelist_Home_md" "$dirbak_Home_md" \
>         "$commandLineOptions" "$separator" "$addressRange" "$regexRange" \
>         "$commandOptions" "$substituteSearch" "$substituteReplace" \
>         "$appendurl"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_2_readme_md?"
>       if ! ask_user 'Task_2_readme_md' "$LINENO" answer; then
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
>       # and l eave (;;)  or  move on (;&)
>       ;&
> 
>     #doc_begin_main----------Task_2_readme_md----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_2_readme_md:
>     #   apply sed to all README.md files 
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_2_readme_md|t2_readme_md|2_readme_md)
>       # Code 
>       # a.) list of all README.md files to which you will apply your script
>       local filelist_README_md="./*-loop/README.md"
>       if ! check_filelist "$filelist_README_md"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to go on?"
>       if ! ask_user 'Task_2_readme_md' "$LINENO" answer; then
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
>       # b.) GLOBAL variable from command line:
>       #shellcheck disable=2153
>       local commandLineOptions="$COMMAND_LINE_OPTIONS"
>       #shellcheck disable=2153
>       local separator="$SEPARATOR"
>       #shellcheck disable=2153
>       local addressRange="$ADDRESS_RANGE"
>       #shellcheck disable=2153
>       local regexRange="$REGEX_RANGE"
>       #shellcheck disable=2153
>       local commandOptions="$COMMAND_OPTIONS"
>       #shellcheck disable=2153
>       local substituteSearch="$SUBSTITUTE_SEARCH"
>       #shellcheck disable=2153
>       local substituteReplace="$SUBSTITUTE_REPLACE"
>       #shellcheck disable=2153
>       local appendurl="$APPENDURL"
>       echo "--$LINENO commandLineOptions: $commandLineOptions"
>       echo "--$LINENO separator: $separator"
>       echo "--$LINENO addressRange: $addressRange"
>       echo "--$LINENO regexRange: $regexRange"
>       echo "--$LINENO commandOptions: $commandOptions"
>       echo "--$LINENO substituteSearch: $substituteSearch"
>       echo "--$LINENO substituteReplace: $substituteReplace"
>       echo "--$LINENO appendurl: $appendurl";
> 
>       # c.) apply sed to filelist_README_md 
>       #     for each file change the diff will be printed
>       #     after every diff there is a user interaction
>       local dirbak_README_md=./bak_README_md/
>       if ! sed_in_files_md "$filelist_README_md" "$dirbak_README_md" \
>         "$commandLineOptions" "$separator" "$addressRange" "$regexRange" \
>         "$commandOptions" "$substituteSearch" "$substituteReplace" \
>         "$appendurl"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_3_git_repos?"
>       if ! ask_user 'Task_3_git_repos' "$LINENO" answer; then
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
>       # and  leave (;;)  or  move on (;&)
>       ;&
>  
>     #doc_begin_main----------Task_3_git_repos----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_git_repos: 
>     #   list all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_git_repos|t3_git_repos|3_gr)
>     # Code 
>       # list of all directories to which you will apply your script
>       local pwd_script    # shell.check warns to make 2 lines, because the
>       pwd_script="$(pwd)" # return value would be ignored in a 1 liner
>       local directorylist="./*-loop*/"
>       
>       # check directory list
>       if ! check_dirlist "$directorylist" "$pwd_script"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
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
>       # and leave (;;)  or  move on (;&) 
>       ;&
> 
>     #doc_begin_main----------Task_3_git_diff-----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_git_diff_HEAD: 
>     #   apply git diff HEAD to all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_git_diff_head|t3_git_diff_head|3_gdh)
>       # Code
>       
>       # list of all directories to which you will apply your script
>       local pwd_script
>       pwd_script="$(pwd)"
>       local directorylist="./*-loop*/"
>       
>       # check status
>       if ! git_diff_head_dirlist "$directorylist" "$pwd_script"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_3_git_status?"
>       if ! ask_user 'Task_3_git_add' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1; 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
> 
>       # and  leave (;;)  or  move on (;&)
>       ;&
>  
>     #doc_begin_main----------Task_3_git_status---------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_git_status: 
>     #   apply git status to all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_git_status|t3_git_status|3_gs)
>       # Code
>       
>       # list of all directories to which you will apply your script
>       local pwd_script
>       pwd_script="$(pwd)"
>       local directorylist="./*-loop*/"
>       
>       # check status
>       if ! git_status_dirlist "$directorylist" "$pwd_script"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_3_git_add?"
>       if ! ask_user 'Task_3_git_add' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1; 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
> 
>       # and  leave (;;)  or  move on (;&)
>       ;&
>        
>     #doc_begin_main----------Task_3_git_add------------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_git_add: 
>     #   apply git add . to all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_git_add|t3_git_add|3_ga)
>      # Code 
>       
>       # list of all directories to which you will apply your script
>       local pwd_script
>       pwd_script="$(pwd)"
>       local directorylist="./*-loop*/"
>       
>       # add
>       if ! git_add_dirlist "$directorylist" "$pwd_script"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_3_git_commit?"
>       if ! ask_user 'Task_3_git_commit' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1; 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
> 
>       # and leave (;;)  or  move on (;&)
>       ;&
>  
>     #doc_begin_main----------Task_3_git_commit---------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_git_commit: 
>     #   apply git commit to all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_git_commit|t3_git_commit|3_gc)
>       # Code
>     
>       # list of all directories to which you will apply your script
>       local pwd_script
>       pwd_script="$(pwd)"
>       local directorylist="./*-loop*/"
>       
>       # commit
>       local timestamp
>       timestamp="$(date)"
>       if ! git_commit_dirlist "$directorylist" "$pwd_script" \
>         "batch run at $timestamp"; then
>         echo "exit: $LINENO"; exit 1 
>       fi
> 
>       # user interaction: 
>       # if the function returns 1, do exit function with return 1
>       # if user answer a, c, b, t act accordingly
>       # answer is passed as a reference not a value! $answer won't work out
>       local answer="the answer will be stored here"
>       echo "--------------------------------------------------------------"
>       echo "would you like to move on to Task_3_git_status?"
>       if ! ask_user 'Task_3_git_status' "$LINENO" answer; then
>         echo "exit: $LINENO"; exit 1; 
>       fi
>       if [[ "$answer" == "a" ]]; then echo "OK, go to task"
>       elif [[ "$answer" == "c" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "b" ]]; then echo "no loop, go to task"
>       elif [[ "$answer" == "t" ]]; then echo "terminate script"; exit 1
>       else echo "$LINENO : something went wrong"
>       fi
>       echo "--------------------------------------------------------------"
> 
>       # a nd  leave (;;)  or  move on (;&)
>       ;&
>        
>     #doc_begin_main----------Task_3_git_push-----------------------------------
>     # -------------------------------------------------------------------------
>     # Task_3_git_push: 
>     #   apply git push to all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_3_git_push|t3_git_push|3_gp)
>       # Code
>     
>       # list of all directories to which you will apply your script
>       local pwd_script
>       pwd_script="$(pwd)"
>       local directorylist="./*-loop*/"
>       
>       # push
>       if ! git_push_dirlist "$directorylist" "$pwd_script"; then
>         echo "exit: $LINENO"; exit 1; fi
> 
>       # Return with code 0
>       return 0
> 
>       # and   leave (;;) or  move on (;&)
>       ;;
>        
>     #doc_begin_main----------Task_4_git_all_steps------------------------------
>     # -------------------------------------------------------------------------
>     # Task_4_git_all_steps: 
>     #   apply git status, git add ., git commit, git push to all repos
>     # -------------------------------------------------------------------------
>     #doc_end_main--------------------------------------------------------------
>     Task_4_git_all_steps|t4_git_all_steps|4_gall)
>       # Code
>     
>       # list of all directories to which you will apply your script
>       local pwd_script
>       pwd_script="$(pwd)"
>       local directorylist="./*-loop*/"
>       
>       # all steps, only one loop for each repository
>       local timestamp
>       timestamp="$(date)"
>       echo "$timestamp"
>       if !  git_all_steps_dirlist "$directorylist" "$pwd_script" \
>         "batch run at $timestamp"; then
>         echo "exit: $LINENO"; exit 1; fi
> 
>       # Return with code 0
>       return 0
> 
>       # and leave (;;)  or  move on (;&)
>       ;;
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
qoolixiloop, 2. Dec. 2018  




[//]: # (links only needed for 'qool-tmux-loop.wiki')

[1]: pictures/Bash_sed_and_git_to_all_repos_overview.png
[2]: pictures/get_options.png
[3]: pictures/version_doc_ihelp.png
[4]: pictures/generate_doc.png
[5]: pictures/ask_user.png
[6]: pictures/file_and_dir_info.png
[7]: pictures/main.png
[8]: pictures/git.png
[9]: pictures/sed_in_files_md.png
[10]: pictures/sed_wrapper_part1.png
[11]: pictures/sed_wrapper_part2.png
[12]: pictures/sed_append_url.png
[50]: https://carbon.now.sh
[51]: #-the-bash-script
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

[303]: https://github.com/qoolixiloop/qool-awk-loop/wiki/awk-cheat-sheet
[304]: https://github.com/qoolixiloop/qool-awk-loop/wiki/bash-script-with-awk-to-learn-from-example
[403]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-script-to-learn-from-example
[404]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-script-template
[405]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-scripting-cheatsheet
[406]: https://github.com/qoolixiloop/qool-bash-loop/wiki/bash-scripting-reference-cards
[407]: https://github.com/qoolixiloop/qool-bash-loop/wiki/learn-bash-by-example,-read-from-and-write-to-files-line-by-line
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


