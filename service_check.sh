#!/bin/bash

read -p "Enter the service name:" service 

status=$(systemctl is-active $service) 

if [ $status = 'active' ]
then 
   echo "service is active ,$status"

else 
 sudo systemctl start  $service

fi
