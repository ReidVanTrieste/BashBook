#!/bin/bash

if [ ! -d $1 ]; then
	echo "error: user does not exist"
fi
case $2 in
	friends)
		if [ -s $1/friends.txt ]; then
			cat $1/friends.txt
		else
			echo "User has no Friends."
		fi
	;;
	page)
		if [ -s $1/page.txt ]; then
			cat $1/page.txt
		else
			echo "User's Page is Empty."
		fi
	;;
	*)
		echo "error: please state friends or page."
	;;
esac
