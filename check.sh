#!/bin/sh
echo "Checking $1"
count=$(grep -c FAILED "$1")
echo "Failed logins: $count"
if [ "$count" -ge 3 ]; then
echo "WARNING: possible brute-force attack"
fi
