#!/usr/bin/bash

mkdir -p /tmp/log_backup

for file in /var/log/*.log; do
    if [ -s "$file" ]; then
        cp "$file" /tmp/log_backup/
        echo "Backed up: $file"
    else
        echo "Skipped empty: $file"

    fi
done
