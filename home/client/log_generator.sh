#!/bin/bash

while true
do
IP="192.168.1.$((RANDOM%255))"
STATUS=$((RANDOM%3))
TIME="$((RANDOM%1000))ms"

echo "$(date) | IP:$IP | STATUS:$STATUS | TIME:$TIME" >> logs/app.log

sleep 1
done
