
fruits=("apple" "banana" "cherry")
declare -a numbers=(1 2 3 4 5)

echo ${fruits[0]}
echo ${fruits[@]}
echo ${#fruits[@]}

fruits[3]="orange"
fruits+=("grape")

echo ${fruits[@]}
echo ${numbers[@]}
echo ${#numbers[@]}
