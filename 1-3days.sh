#!/bin/bash
log_file="/var/log/health_check.log"
d=$(df -h /| awk 'NR==2 {print$5}' | sed 's/%//')
 echo "Disk Used:$d"   
 read -p "Enter the service name:" service
  a=$(sudo systemctl is-active "$service")
   echo "service status:$a"


if [ "$d" -ge 80 ]
then
  echo "$(date):Disk usage is high" >> $log_file 
else
  echo "$(date):Disk usage is normal" >>$log_file

fi

if [ "$a" != "active" ]
then
  sudo systemctl start "$service"
    echo "$(date):$service, started " >> $log_file
else
 echo "$service is active"
fi
