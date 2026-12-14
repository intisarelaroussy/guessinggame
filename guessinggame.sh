
function count_files {
    ls -1A | wc -l
}
correct=$(count_files)
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
while true
do
    read -p "Enter your guess: " guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif (( 10#$guess < correct ))
    then
        echo "Too low! Try again."
    elif (( 10#$guess > correct ))
    then
        echo "Too high! Try again."
    else
        echo "Congratulations! Correct answer."
        break
    fi
done
