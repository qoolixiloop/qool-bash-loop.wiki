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
> All right, that's it, congratulation! That went really well. We already reached the end of one of the most informative and comprehensive free tutorials about Bash scripting, that can be found on the internet. After a short break, you probably also want to have a look at the [link section][52] below or even visit one of my other repositories. You can find all the links on the [Home page][402] of this Wiki repository. If you would like to make a donation you can go to the [About Me][53] section or click the Donate Paypal-button. 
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


