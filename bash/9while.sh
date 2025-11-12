#!/bin/bash

i=1
n=1
echo "First trying the while loop"
while [ $i -le 10 ]
do
    echo "$n * $i = $(expr $i \* $n)"
    i=$(expr $i + 1)
done

echo
echo "Now trying the for loop"
for i in 1 2 3 4 5
do 
    echo "Welcome $i times"
done


for i in {1..5}; do
    echo "Number: $i"
done

fruits=("apple" "banana" "cherry")
for fruit in "${fruits[@]}"; do
    echo "Fruit: $fruit"
done

for file in *.sh; do
    echo "Processing: $file"
done
