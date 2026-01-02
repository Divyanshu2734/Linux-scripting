#!/bin/bash
read -p "enter the folder name:" folder
mkdir $folder  #folder creation

echo "folder is created successfully: press enter to create file "

cd $folder

read -p "Enter the file name:" file_name     #file creation
 touch $file_name


