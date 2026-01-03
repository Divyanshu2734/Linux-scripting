#!/bin/bash

echo "Health checkup of My System"
echo "enter x to quit the health_check"

for i in {1..3}
do
read -p "Choose the option number you want to check: 1: memory space 2:Disk space 3:cpu details:" M

if [ $M -eq 1 ];
 then
     free -h

elif [ $M -eq 2 ];
then
  df -h

elif [ $M -eq 3 ];
then
  lscpu
elif [ "$M"="x" ];
then
 break

else
 echo "You have not choosed right option choose it again"
  ./health_check.sh

fi
done
echo "Check the system service of your device"

read -p "Enter the service name:" name

data=$(sudo systemctl is-active "$name")

echo "$data"

if [ "$data" = "inactive" ];
then
 sudo systemctl start "$name"
 value=$(sudo systemctl status "$name")
 echo "Final status of the service:$value"

fi
