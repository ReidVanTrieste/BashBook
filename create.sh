#!/bin/bash

#If no input is added
if [ "$1" = "" ] || [ "$1" = " " ]; then
	echo "error: No Input Provided"
	exit 1
fi
#IF statement to create User/Directory
if [ -d $1 ]; then
	#If User entered is already a directory
	echo "error: User Already Exists"
else
	#create new directory
	mkdir $1
	#create files for directory; page file and friend's file
	touch $1/page.txt $1/friends.txt
	echo "New User Has Been Created!"
fi
