#!/bin/bash

# bash llm_prompt_examples.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$HOME/Desktop"

dt=$(date '+%d/%m/%Y %H:%M:%S')
dt_save=$(date '+%d%m%Y_%H%M%S')

# ask user for input
read -p "Enter the ticket issue url: " ticket_issue
echo ""
echo "Do you have a pull request - enter y for yes or n for no"
echo ""

read -p "Enter your choice (y/n): " choice
choice=$(echo "$choice" | tr '[:upper:]' '[:lower:]')

if [ "$choice" = "y" ]; then
	echo ""
	read -p "Enter the pull request url: " pull_req
fi

echo ""
echo "---------------------------------------"
echo "--------------- output ----------------"
echo "---------------------------------------"
echo ""

if [ "$choice" = "n" ]; then

	{
	echo "$dt"
	echo ""
	echo "---------------------------------------"
	echo "---- LLM Example 1 (lower effort) -----"
	echo "---------------------------------------"
	echo ""

	echo "Review the changes requested in $ticket_issue and provide any guidance or examples of how to fix this. Do not do the work for me - let me learn how to solve it on my own by providing helpful hints or pointers on how to successfully resolve the issue.

Provide the simplest approach which requires the minimum amount of time, learning and effort to implement and make it as concise as possible. Do not add any extra steps. Stick to the ticket brief. Make use of any existing functions in the repo. Keep any changes in the same style as similar code found in the repo.

Do not run any bash scripts. You can web fetch urls. Do not run anything and do not test anything. Do not make any code changes to any existing files. Do not download any files. Do not commit any changes. Do not push or make pull requests.

Just provide clear, simple, well-explained step-by-step example code only and make it clear how each step relates to the last. I like having clear and detailed step-by-step instructions, with simple language and no ambiguity. Make it clear what to change, where, how it works and how it relates to the previous step. Do not skip over any details or steps. Make everything clear, obvious and apparent.

Provide two examples of how to make each change of the required adjustment and for each change explain how it works. Also explain what the difference is between the two approaches and which is preferred and why.

Priority should be given to keeping code and functions consistent across the repo, using the minimum amount of code whilst ensuring operations are as fast or optimal as they can be."

	echo ""
	echo "---------------------------------------"
	echo "---- LLM Example 2 (middle effort) ----"
	echo "---------------------------------------"
	echo ""

	echo "Review the changes requested in $ticket_issue and provide generic, example code with explanations as to what it does and how it works also any guidance or examples of how to fix this. Do not do the work for me - let me learn how to solve it on my own by providing helpful hints or pointers on how to successfully resolve the issue. Do not generate the solution for me but guide me on how to create it myself.

Provide the simplest approach which requires the minimum amount of time, learning and effort to implement and make it as concise as possible. Do not add any extra steps. Stick to the ticket brief. Make use of any existing functions in the repo. Keep any changes in the same style as similar code found in the repo.

Do not run any bash scripts. You can web fetch urls. Do not run anything and do not test anything. Do not make any code changes to any existing files. Do not download any files. Do not commit any changes. Do not push or make pull requests.

Just provide clear, simple, well-explained step-by-step example code only and make it clear how each step relates to the last. I like having clear and detailed step-by-step instructions, with simple language and no ambiguity. Make it clear what to change, where, how it works and how it relates to the previous step. Do not skip over any details or steps. Make everything clear, obvious and apparent.

Provide two examples of how to make each change of the required adjustment and for each change explain how it works. Also explain what the difference is between the two approaches and which is preferred and why.

Priority should be given to keeping code and functions consistent across the repo, using the minimum amount of code whilst ensuring operations are as fast or optimal as they can be."

	echo ""
	echo "---------------------------------------"
	echo "---- LLM Example 3 (most effort) ------"
	echo "---------------------------------------"
	echo ""

	echo "Review the changes requested in $ticket_issue and provide generic, example code with explanations as to what it does and how it works also any guidance or examples of how to fix this. Do not do the work for me - let me learn how to solve it on my own by providing helpful hints or pointers on how to successfully resolve the issue. Do not generate the solution for me but guide me on how to create it myself. Use only official documentation to provide relevant examples and reference the source for these.

Provide the simplest approach which requires the minimum amount of time, learning and effort to implement and make it as concise as possible. Do not add any extra steps. Stick to the ticket brief. Make use of any existing functions in the repo. Keep any changes in the same style as similar code found in the repo.

Do not run any bash scripts. You can web fetch urls. Do not run anything and do not test anything. Do not make any code changes to any existing files. Do not download any files. Do not commit any changes. Do not push or make pull requests.

Just provide clear, simple, well-explained step-by-step example code only and make it clear how each step relates to the last. I like having clear and detailed step-by-step instructions, with simple language and no ambiguity. Make it clear what to change, where, how it works and how it relates to the previous step. Do not skip over any details or steps. Make everything clear, obvious and apparent.

Provide two examples of how to make each change of the required adjustment and for each change explain how it works. Also explain what the difference is between the two approaches and which is preferred and why.

Priority should be given to keeping code and functions consistent across the repo, using the minimum amount of code whilst ensuring operations are as fast or optimal as they can be."

	echo ""

	} | tee "$OUTPUT_DIR/git_llm_examples_$dt_save.txt" # "$SCRIPT_DIR/git_llm_examples.txt"

elif [ "$choice"  = "y" ]; then
	{
	echo ""
	echo "---------------------------------------"
	echo "------------ LLM Example 1 ------------"
	echo "---------------------------------------"
	echo ""

	echo "Review the changes made in $pull_req against the $ticket_issue and provide any guidance or examples of how to fix this. Do not do the work for me - let me learn how to solve it on my own by providing helpful hints or pointers on how to successfully resolve the issue.

Do not add any extra steps. Stick to the ticket brief. Make use of any existing functions in the repo. Keep any changes in the same style as similar code found in the repo.

Do not run any bash scripts. You can web fetch urls. Do not run anything and do not test anything. Do not make any code changes to any existing files. Do not download any files. Do not commit any changes. Do not push or make pull requests.

Just provide clear, simple, well-explained step-by-step example code only and make it clear how each step relates to the last. I like having clear and detailed step-by-step instructions, with simple language and no ambiguity. Make it clear what to change, where, how it works and how it relates to the previous step. Do not skip over any details or steps. Make everything clear, obvious and apparent.

Provide two examples of how to make each change of the required adjustment and for each change explain how it works. Also explain what the difference is between the two approaches and which is preferred and why.

Priority should be given to keeping code and functions consistent across the repo, using the minimum amount of code whilst ensuring operations are as fast or optimal as they can be."

	echo ""
	echo "---------------------------------------"
	echo "------------ LLM Example 2 ------------"
	echo "---------------------------------------"
	echo ""

	echo "Review the changes made in $pull_req against the  $ticket_issue and test my knowledge and understanding of the proposed changes by quizzing me with multiple choice questions and answers, one at a time. So that I can learn and better understand what has changed and how it works. You can web fetch urls. Do not use the same correct answer choice each time.
	"

	echo ""
	echo "---------------------------------------"
	echo "------------ LLM Example 3 ------------"
	echo "---------------------------------------"
	echo ""

	echo "Review the unit tests in $pull_req against the requirements in $ticket_issue and review what may need adjusting to meet all acceptance test criteria. Do not overcomplicate any unit tests and keep things as simple and concise as they can be. Only use existing libraries in the requirements/requirements.txt. Do not import any new libraries. Provide the code needed to fix any issues using the criteria mentioned.

Do not add any extra steps. Stick to the ticket brief. Make use of any existing functions in the repo. Keep any changes in the same style as similar code found in the repo.

Do not run any bash scripts. You can web fetch urls. Do not run anything and do not test anything. Do not make any code changes to any existing files. Do not download any files. Do not commit any changes. Do not push or make pull requests.

Just provide clear, simple, well-explained step-by-step example code only and make it clear how each step relates to the last. I like having clear and detailed step-by-step instructions, with simple language and no ambiguity. Make it clear what to change, where, how it works and how it relates to the previous step. Do not skip over any details or steps. Make everything clear, obvious and apparent.

Provide two examples of how to make each change of the required adjustment and for each change explain how it works. Also explain what the difference is between the two approaches and which is preferred and why.

Priority should be given to keeping code and functions consistent across the repo, using the minimum amount of code whilst ensuring operations are as fast or optimal as they can be."

	echo ""

	} | tee "$OUTPUT_DIR/git_llm_examples_$dt_save.txt" # "$SCRIPT_DIR/git_llm_examples.txt"

	echo ""

	echo "---------------------------------------"
	echo "----------------- PR ------------------"
	echo "---------------------------------------"
	echo ""
	echo "For PR: Hello - this PR: $pull_req should solve the ticket: $ticket_issue"

else
	echo "Invalid choice"
fi

