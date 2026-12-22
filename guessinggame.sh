#!/usr/bin/env bash

count_files() {
    local count=0 file
    for file in ./* ./.[!.]* ./..?*; do
        if [ -f "$file" ] && [ ! -L "$file" ]; then
            count=$((count + 1))
        fi
    done
    echo "$count"
}

answer=$(count_files)
echo "How many files are in the current directory?"

while true; do
    printf 'Enter your guess: '
    read -r guess || exit 1
    case "$guess" in
        ''|*[!0-9]*)
            echo "Enter a non-negative whole number."
            continue
            ;;
    esac

    while [ "${guess#0}" != "$guess" ] && [ "$guess" != 0 ]; do
        guess=${guess#0}
    done

    if [ "${#guess}" -gt "${#answer}" ] || [ "$guess" -gt "$answer" ]; then
        echo "Too high! Try again."
    elif [ "$guess" -lt "$answer" ]; then
        echo "Too low! Try again."
    else
        echo "Congratulations! You guessed the correct number of files."
        break
    fi
done
