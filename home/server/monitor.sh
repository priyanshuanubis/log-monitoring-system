#!/bin/bash

while true
do
grep "STATUS:2" logs/app.log >> reports/alerts.log
sleep 5
done
