#!/bin/bash

if [ "$#" -eq 0 ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi


if [ ! -d "/srv/$1" ]; then
   echo "/srv/$1 does not exist"
   exit 1
fi

tar -czf "/srv/backups/$1_$(date +%Y-%m-%d).tar.gz" "/srv/$1"
echo "backup saved"
