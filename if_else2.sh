#!/bin/bash
for i in {1..3}
do
read -p "Enter the file name:" file

if [ -e "$file" ]
then
 echo "file exist"

else
  echo "file does not exist"

fi
done
