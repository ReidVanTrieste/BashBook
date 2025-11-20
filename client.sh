#!/bin/bash

# Check if pipes exist, if not, wait for server to create them
while [ ! -p server.pipe ] || [ ! -p client.pipe ]; do
    sleep 1
done

clean_up() {
    exit 0
}

trap clean_up EXIT

echo "Connected to server. Type 'help' for available commands."

while true; do
    # Read user input
    read -r -p "> " command args
    
    # Send command to server
    echo "$command $args" > server.pipe
    
    # Read response from server
    while read -r response; do
        echo "$response"
    done < client.pipe
    
    # Exit if the command was to quit
    if [[ "$command" =~ ^(exit|quit|end|leave)$ ]]; then
        break
    fi
done
