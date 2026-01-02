#!/bin/bash
for i in {1..4}
do
read -p "Enter your Emp code:" num

if [ $num -eq 8719 ]
then
  echo "Hii,I am Divyanshu"
elif [ $num -eq 8720 ]
then
  echo "Hii,I Am Anurag Mishra"

elif [ $num -eq 8721 ]
then
   echo "Hii,I am Satyam Singh"

else
  echo "Emp Code does not Exist"
fi
done

