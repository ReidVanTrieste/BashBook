#!/bin/bash

# Create named pipes for bidirectional communication
mkfifo server.pipe
mkfifo client.pipe

clean_pipe() {
	rm -f server.pipe client.pipe
	exit 0
}

trap clean_pipe EXIT

echo "Server started. Waiting for clients..."

while true; do
	# Read command from client
	read -r request arg1 arg2 arg3 < server.pipe
	
	# Process the command and send response back to client
	case $request in
		add)
			./add.sh "$arg1" "$arg2" > client.pipe
		;;
		create)
			./create.sh "$arg1" > client.pipe
		;;
		post)
			./post.sh "$arg1" "$arg2" "$arg3" > client.pipe
		;;
		display)
			./display.sh "$arg1" "$arg2" > client.pipe
		;;
		help)
			{
				echo "add arg1 arg2: arg1 user adds arg2 user to arg1's friend list."
				echo "create arg1: creates a new user, arg1."
				echo "post arg1 arg2 arg3: arg1 user writes arg3 to arg2 user."
				echo "display arg1 arg2: displays the written data on a user's friendlist (friends) or page (page)."
				echo "help: shows this screen."
				echo "exit: exits from the script. quit, end, leave also work."
			} > client.pipe
		;;
		exit | quit | end | leave)
			echo "Goodbye!" > client.pipe
			exit 0
		;;
		*)
			echo "Unknown command. Type 'help' for available commands." > client.pipe
		;;
	esac
done
