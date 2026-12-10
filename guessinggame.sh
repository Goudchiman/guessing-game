
#!/bin/bash

# Function to count files in current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the correct number of files
number=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Continue asking until the guess is correct
while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$number" ]
    then
        echo "Your guess is too low!"
    elif [ "$guess" -gt "$number" ]
    then
        echo "Your guess is too high!"
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
