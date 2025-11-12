#!/bin/bash

echo "Enter Two numbers: "
read a
read b

echo "Enter Choice: "
echo "1. Addition"
echo "2. Substraction"
echo "3. Multiplication"
echo "4. Division"
echo -n

read ch

case $ch in 
    1)
        res=`echo $a + $b | bc`
        echo "The addition of $a and $b is $res"
        ;;

    2)
        res=`echo $a - $b | bc`
        echo "The substraction of $a and $b is $res"
        ;;
    3)
        res=$(echo $a \* $b | bc)
        echo "The multiplicatoin of $a and $b is $res"
        ;;
    4)
        res=$(echo "scale=2; $a / $b" | bc)
        echo "The division of $a and $b is $res"
        ;;
esac
