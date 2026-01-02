#!/bin/bash

ind_array=(val1 val2 val3)
ind_array[0]=1
ind_array[1]=2
ind_array[2]=3
ind_array[3]=4
for i in "${ind_array[@]}"
do
   echo "$i"
done

declare -A end_array
end_array["name"]="Divyanshu"
end_array["surname"]="Bhatt"

echo "${end_array[name]}"
echo  "${end_array[surname]}"

echo "${#ind_array[@]}"

echo "${#end_array[@]}"
echo "${#end_array[name]}"
