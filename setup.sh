#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"
groupadd "sales$N"
groupadd "hr$N"
useradd -m -g "sales$N" "ali$N"
useradd -m -g "sales$N" "sara$N"
useradd -m -g "hr$N" "omar$N"
useradd -m -g "hr$N" "zara$N"

mkdir "/srv/sales$N"
mkdir "/srv/hr$N"

chown "root:sales$N" "/srv/sales$N"
chown "root:hr$N" "/srv/hr$N"

chmod 2770 "/srv/sales$N"
chmod 2770 "/srv/hr$N"

mkdir /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups
echo "setup run complete"

