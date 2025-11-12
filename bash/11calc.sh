#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Usage: $0 <number1> <number2> <operation>"
    echo "Operations: 1=Addition, 2=Subtraction, 3=Multiplication, 4=Division"
    exit 1
fi

a=$1
b=$2
ch=$3

if ! [[ "$a" =~ ^-?[0-9]+\.?[0-9]*$ ]] || ! [[ "$b" =~ ^-?[0-9]+\.?[0-9]*$ ]]; then
    echo "Error: First two parameters must be numbers"
    exit 1
fi

if ! [[ "$ch" =~ ^[1-4]$ ]]; then
    echo "Error: Operation must be 1, 2, 3, or 4"
    echo "1=Addition, 2=Subtraction, 3=Multiplication, 4=Division"
    exit 1
fi

case $ch in 
    1)
        res=$(echo "$a + $b" | bc)
        echo "The addition of $a and $b is $res"
        ;;
    2)
        res=$(echo "$a - $b" | bc)
        echo "The subtraction of $a and $b is $res"
        ;;
    3)
        res=$(echo "$a * $b" | bc)
        echo "The multiplication of $a and $b is $res"
        ;;
    4)
        if [ "$b" = "0" ]; then
            echo "Error: Division by zero is not allowed"
            exit 1
        fi
        res=$(echo "scale=2; $a / $b" | bc)
        echo "The division of $a and $b is $res"
        ;;
esac
