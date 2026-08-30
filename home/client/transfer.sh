#!/bin/bash

while true
do
scp logs/app.log server@localhost:/home/server/logs/ 2>/dev/null
sleep 5
done
