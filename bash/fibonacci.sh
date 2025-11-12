#!/bin/bash

echo "Fibonacci sequence (first 10 numbers):"

a=0
b=1
count=1

echo -n "$a "

while [ $count -lt 10 ]; do
    echo -n "$b "
    next=$((a + b))
    a=$b
    b=$next
    count=$((count + 1))
done

echo
