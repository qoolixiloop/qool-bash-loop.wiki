<h1 align="center"> qool-bash-loop.wiki </h1>
<h2 align="center"> Learn BASH Shell-and-Command-Language from example </h2>


### 💖 Welcome Dear Friend!  
> You are visiting the qoolixiloop **Bash Wiki**. Please read on, if you like to find out, how you can profit from it.  
> Enjoy!  
> :sparkles:


### ⏳ TL;DR 
> Usually, **Bash** is only one of many programming languages Linux professionals use. Especially, if only used from time to time, switching to it again is only easy, if one either has an eidetic memory or a good example script at one's fingertips. For all those not like Sheldon Cooper this Wiki page might be a real game-changer. Please click the button below to see what you can learn from the content of this site.  
> <details>
> <summary> 📖  show more about the content of this site </summary>
> ⏳
>
> ####  How the code is presented to work as a reference
>
> <details>
> <summary> 📖  show me the website's main objective </summary>
> ⏳
>
> The main objective is to present Bash code in such a way, that it naturally becomes your personal first choice to visit this page, when a specific question arises, about how to do things, you probably already struggled once in the past. For that reason, I decided to use **nicely highlighted pictures of my Bash code**, to make it easy to read. And because code is usually not easy to read, there is a lot of **help text**, describing what the script, its functions and the used language constructs do. To allow you to use the **Browser's search function**, the whole code is also available here with search tags in its original text form.  
> ⏳
> </details>
>
> #### Why it makes sense using a huge Bash script 
>
> <details>
> <summary> 📖  show me the reason for this approach </summary>
> ⏳
>
> A general problem when learning a language, with e.g. YouTube videos, is that one is suddenly drawn into the details and **the big pitcure** fades away. This is mainly the reason, why I wanted a **simple framework** containing a **main() function**, that is called, when the script is executed, and which is used to call all the functions, that are defined in the same script. That's nothing new, most languages are naturally designed to do it that way. What is less known, is that **like in Python**, a simple two liner is enough to make that also work in Bash scripts.  
> The main problem with **huge scripts** though, is that they are not easy to scroll. An effective solution to that, and with the nice side effect of always having the big picture back with one keystroke, is to use **folding**. Folding allows to switch between the different levels of detail and it is also the way, I am going to present the text and code on my web pages. At one click the big picture is shown and with another click one digs deeper into the details.  
> ⏳
> </details>
>
> #### What the script is used for and what can be learned from it
>
> <details>
> <summary> 📖  show me more about use cases and language constructs  </summary>
> ⏳
>
> The script is a work in progress and I use it to **build my web pages on GitHub**. It helps me to automate tasks that affect many files or folders in exactly the same way. Instead of clicking the same things again and again, the script asks me step by step what I want it to do, and whether I want the chosen task also to be applied to this file or that folder. This is a huge time saver when working on 30 repositories simultaneously.  
> The main tasks I can perform are the **communication with Git and GitHub** and **pattern search and replace with SED and GREP**. Because there is a growing number of tasks in the script, a **Doc and Help function** is in place, which tells me, how to call a task and what it is doing. To make that work, I wrote a small **parser in AWK language**, that searches for the keywords help or doc and then writes out the help or doc text into the shell, which I wrote for each task. In order to have more flexibility for certain tasks, I can call the script with options and local or global variables. To make that work, I implemented a **command-line-options parser**.  
> In order to make that work, I used all the usual language constructs, like **reading, writing, searching, replacing or deleting text** in files, making use of **Regex** search patterns, working with **strings and cutting out substrings**, **construct, print and loop through arrays**, using **for- and while-loops**, **if- and case-statements**, user interaction with **reading and writing text from and into the shell**. But I also used some less known components offered by shell scripting languages, like **passing and returning function arguments as a reference** instead of passing them as a value, as well as making the script **only call the main() function when it is exectuted**, but not when it is source by another script.
>
> Now, I hope this was not too long to read and you are even more curious about
> what comes in the next sections.  
> ⏳
> </details>
>
> ⏳
> </details>


### 📚 The Bash Script
> This section contains images and explanations as well as the code in text form to be able to make a text search with the Browser's search function.  
> The first subsection **Framework Overview** may be quite challenging. It contains lots and lots of useful information, which is also applicable for many other programming languages.  
> The second subsection **Framework Functions** is rather easy to understand
> and especially the parts about processing the command-line-options and parsing the script for help and doc information is very useful and instructive.  
> The third subsection **User defined Functions** is extremly easy with respect to the Git and GitHub part and rather challenging with respect to SED and  GREP part. Both Unix command-line-utilities as well as their powerful alternative AWK are over 40 year old, but still widely used. You will recognize many of the same concepts in newer tools and languages.  
> The fourth subsection covers the **Main()** and is very easy to understand.  
> And finally, the fifth subsection contains **the whole code in text form**.  
> All images in this sections were made with a Vim Plugin that sends the code to [Carbon.Now.Sh][50]
> <details>
> <summary>📖  tell me more about the script </summary>
> 📚
>
> #### Framework Overview 
> <details>
> <summary>📖  show me the framework overview image </summary>
> 📚
>
> The framework is divided into four parts. The **first part** consitsts of framework related functions, which are some kind of helper functions to provide basic functionalities for many scripts. The **second part** consists of sourced scripts, global variables and user related functions, which are very specific for each script and provide those functionalities, the script is intended for. The **third part** consists of the `main()` function. The different tasks the script can be started with, are placed within mutually exclusive predicates of a `case statement`. All the specific task related functions are called here, whereas built-in shell commands are usually not directly called here, but put into a wrapper function within the first two parts. The **fourth part** consists of boilerplate code, which transform Bash in a language similar to Python, because this code line starts the `main()` function only, if the script is executed directly and not if it is sourced by another script.  
>  
> Now, this is a **very important** paragraph, because it explains what happens, when the script is called from command line, i.e. the data and control flow through the script. Lets assume we want to execute the task, which show the Git status of all repositories with the command `./thisScript --task Task_3_git_status`: the shell reads **line 1** and sees the so called shebang containing Bash, and starts the Bash interpreter. The Bash interpreter now reads line by line, it ignores empty lines and comments and sees the function definitions between **line 25 and 37** which it reads from the harddisk into memory. Then it reaches **line 65 to 69** and if there were other scripts to source or global variables, it would load them into memory. Then it reads the **lines 70 to 197**, sees the function definitions, and loads them into memory, until it reaches **line 198**. Up to now, nothing has been executed, and the Bash interpreter on thatline now checks, if the script is not sourced by another script, but run from command line and starts the main function with `main "$@"`. Because of the "$@", it passes all the command line arguments to it. Now, the execution of main starts at **line 99**. The Bash interpreter then reaches **line 115** and sees the framework function `get_options "$@"`, jumps to **line 33** and passes all command line arguments to the function. Inside `get_options()` the command line argument `--task Task_3_git_status` are check against some logic, which will be discussed in the next section and sets the global variable `START_AT_TASK` equal to `Task_3_git_status`. After that the Bash interpreter jumps back to **line 115** and goes on, until it reaches **line 147**. The case statement now checks what value was assigned to the global variable `START_AT_TASK`, sees `Task_3_git_status` and jumps to **line 163**. Between **line 163 and 164** there is, which we will see later, some code to load the repository names, ask the the user whether he wants to apply the task to the next repository and then jumps to **line 88** and executes the function `git_status_dirlist "$all_repos"`. Inside the function there is some user interaction and the function `git status repository` is called in a loop for all repositories. When finished the Bash interpreter jumps to **line 164** and moves on in the same manner until it sees a `;;` or the user tells it to stop. At that point the Bash interpreter jumps to **line 199** and leaves the script.  
>  
> That's it! The next section discusses the framework related functions. You are going to learn, how AWK can be used to create a `--help` or `--doc` option and how options from command line calls can be extracted and used to change global variables and the control flow, as we just have seen in the last paragraph.  
>
> ![Bash script overview][1]
>
> 📚
> </details>
>
> #### The Framework Functions
>
> <details>
> <summary>📖  show me the framework functions </summary>
> 📚
> 
> ##### Command-Line-Options extraction and processing
>
> <details>
> <summary>📖  show me the command line options function </summary>
> 📚
>
> ![get options function][2]
>
> 📚
> </details>
>
> ##### Version-, Doc- and Help Functions
> Let us start with something easy
> <details>
> <summary>📖  show me the functions for help-, doc-, and version infos </summary>
> 📚
>
> ![version doc help][2]
>
> 📚
> </details>
>
> ##### AWK Doc- and Help Parser
> 
> <details>
> <summary>📖  show me how AWK can create Bash Docs </summary>
> 📚
>
>
> </details>
>
> ##### Doc- and Help Parser
> 
> <details>
> <summary>📖  show me how AWK can create Bash Docs </summary>
> 📚
>
>
> </details>
>
> ##### Command-Line-Options extraction
>
> <details>
> <summary>📖  show me how to extract command line options </summary>
> 📚
>
>
> 📚
> </details>
>
> ##### Doc- and Help Parser
> 
> <details>
> <summary>📖  show me how AWK can create Bash Docs </summary>
> 📚
>
>
> </details>
>
>
> 📚
> </details>
> 
>
> #### The User defined Functions
>
> <details>
> <summary>📖  show me some useful user defined functions </summary>
> 📚
>
>
> 📚
> </details>
>
> #### The Main() Function 
>
> <details>
> <summary>📖  show me how to structure the tasks in the main() function </summary>
> 📚
>
>
> 📚
> </details>
>
>
> #### The whole script in text form
> After clicking the button below the whole script opens in text form and with some Markdown syntax highlighting. You may use it to search with your Browser's search function and copy/paste whatever you need for your own scripts.  
>
> <details>
> <summary>📖  show summary for arrays </summary>
> 📚
>
>
> 📚
> </details>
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
qoolixiloop, 23. Nov. 2018  




[//]: # (links only needed for 'qool-tmux-loop.wiki')

[1]: pictures/Bash_sed_and_git_to_all_repos_overview.png
[2]: pictures/get_options.png
[3]: pictures/version_doc_ihelp.png
[4]: pictures/Bash_sed_and_git_to_all_repos_func_3.png
[5]: pictures/Bash_sed_and_git_to_all_repos_func_4.png
[6]: pictures/Bash_sed_and_git_to_all_repos_func_5.png
[7]: pictures/Bash_sed_and_git_to_all_repos_func_6.png
[8]: pictures/Bash_sed_and_git_to_all_repos_func_7.png
[9]: pictures/Bash_sed_and_git_to_all_repos_func_8.png
[10]: pictures/Bash_sed_and_git_to_all_repos_func9.png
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


