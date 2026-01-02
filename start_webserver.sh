#!/bin/bash


#Write a script that automatically starts a web server (Apache or Nginx) if it is not running.
read -p "enter the webserver name:" name
a=$(sudo systemctl is-active $name)
echo "$a"
if [ "$a"!="active" ] 

then 
   sudo systemctl start $name

fi

