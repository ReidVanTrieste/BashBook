#!/bin/bash

if [ "$1" = "" ] || [ "$2" = "" ]; then
	echo "error: missing at least one argument"
	exit 1
fi
#if arg1 user does not exist
if [ ! -d $1 ]; then
	echo "error: First User Does Not Exist"
	exit 1
fi
#if arg2 user does not exist
if [ ! -d $2 ]; then
	echo "error: Second User Does Not Exist"
	exit 1
fi
#if arg3 text does not exist
if [ ! "$3" ] || [ "$3" = "" ] || [ "$2" = " " ]; then
	echo "error: No text to add to page"
	exit 1
fi
#arg1 user adds arg3 text to arg2 user's page
echo "$1: $3" >> $2/page.txt
echo "New message has been added"
