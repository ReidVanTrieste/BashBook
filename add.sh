#!/bin/bash

#if arg1 user does not exist
if [ ! -d $1 ]; then
	echo "error: User Does Not Exist"
	exit 1
fi
#if arg2 user does not exist
if [ ! -d $2 ]; then
	echo "error: User Does Not Exist"
	exit 1
fi
if [ "$1" = "" ] || [ "$2" = "" ]; then
	echo "error: missing at least one argument"
	exit 1
fi
#if arg2 user is already a friend of arg1 user
if grep -q "$2" $1/friends.txt; then 
	echo "error: User $2 Is Already A Friend Of $1"
#else, arg1 not friends with arg2, add arg2 to arg1's friend list
else
	echo "$2" >> $1/friends.txt
	echo "New friend has been added"
fi
