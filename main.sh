#!/bin/sh

echo "0:Rock, 1:Paper, 2:Scissors"
read choice

computer=$(shuf -i 0-2 -n 1)


#0 tas
#1 kagit
#2 makas

if [ $computer -eq 0 ]; then
    echo "Computer: Rock"
elif [ $computer -eq 1 ]; then
    echo "Computer: Paper"
elif [ $computer -eq 2 ]; then
    echo "Computer: Scissors"
fi



if [ $choice -eq 0 ]; then
    echo "Player: Rock" 
    if [ $computer -eq 1 ]; then
        echo "Computer wins."; exit 1
    fi

elif [ $choice -eq 1 ]; then
    echo "Player: Paper"
    if [ $computer -eq 2 ]; then
        echo "Computer wins."; exit 1
    fi

elif [ $choice -eq 2 ]; then
    echo "Player: Scissors"
    if [ $computer -eq 0 ]; then
        echo "Computer wins."; exit 1
    fi
fi

if [ $computer -eq $choice ]; then
    echo "Tie."; exit 1 
fi

echo "You win.";