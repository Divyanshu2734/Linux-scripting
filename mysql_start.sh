#!/bin/bash
echo "which service you want to start:" 
read service
sudo systemctl start $service


