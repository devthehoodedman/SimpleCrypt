#!/bin/bash
cat <<'EOF'


  ▄▄▄▄▄                    ▄▄      ▄   ▄▄▄▄
 ██▀▀▀▀█▄                   ██     ▀██████▀                  █▄
 ▀██▄  ▄▀ ▀▀ ▄              ██       ██     ▄               ▄██▄
   ▀██▄▄  ██ ███▄███▄ ████▄ ██ ▄█▀█▄ ██     ████▄██ ██ ████▄ ██
 ▄   ▀██▄ ██ ██ ██ ██ ██ ██ ██ ██▄█▀ ██     ██   ██▄██ ██ ██ ██
 ▀██████▀▄██▄██ ██ ▀█▄████▀▄██▄▀█▄▄▄ ▀█████▄█▀  ▄▄▀██▀▄████▀▄██
                      ██                           ██  ██
                      ▀                          ▀▀▀   ▀

EOF
echo ""

#Ask if the user want to encrypt or decrypt.

echo -e "\e[1mDo you want to encrypt or decrypt a file?\e[0m"

echo "" #Add a new line.

#Loop to validate input.
while true; do
    read -rp "Write 1 to encrypt. Write 2 to decrypt or write q to quit: " input
    if [[ "$input" == "1" || "$input" == "2" || "$input" == "q" ]]; then
        break
    fi
    echo "Invalid input. Please enter 1 or 2 or q"
done

#Show to the user his input and ask if they are sure.

if [[ "$input" == "1" ]]; then
    echo ""
    echo "You chose to encrypt, are you sure? y/n"
    echo ""
elif [[ "$input" == "2" ]]; then
    echo ""
    echo "You chose to decrypt, are you sure? y/n"
    echo "" #Add a new line
elif [[ "$input" == "q" ]]; then
    echo "Quitting..."
    echo "" #Add a new line
    exit 0
fi

#Loop to confirm or not the operation.
while true; do
    read -rp "Write y to confirm. Write n to cancel: " confirmation
    if [[ "$confirmation" == "y" ]]; then
    echo ""
    echo -e "\e[1mConfirmed\e[0m"
    echo ""
        break
elif [[ "$confirmation" == "n" ]]; then
    echo ""
    echo -e "\e[1mCanceled\e[0m"
    echo "" #Add a new line
    exec bash "$0" "$@" #Return user to the beginning.
        break
    fi
    echo -e "\e[1mInvalid input. Please enter y or n \e[0m"
done

#Ask the user to specify the file name and do the operation.
read -e -rp "Write the name of the file exactly as it it's written (do not include ''): " filename
echo ""
echo $filename
echo ""
if [[ "$input" == "1" ]]; then
    echo "Encrypting...."
    gpg -c "$filename"
elif [[ "$input" == "2" ]]; then
    echo "Decrypting...."
    gpg -d "$filename"
fi

#Loop to do another operation or quit the program.
while true; do
    read -rp "Write q to quit or a to do another operation. " finalq
    if [[ "$finalq" == "q" ]]; then
    echo ""
    echo -e "\e[1mQuitting....\e[0m"
    echo ""
    exit 0
        break
elif [[ "$finalq" == "a" ]]; then
    echo ""
    echo -e "\e[1mRestarting the program....\e[0m"
    echo "" #Add a new line
    exec bash "$0" "$@" #Return user to the beginning.
        break
    fi
    echo -e "\e[1mInvalid input. Please enter q or a \e[0m"
done
