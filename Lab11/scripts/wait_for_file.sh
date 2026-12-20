#!/usr/bin/bash

n=1
while [ $n -le 5 ]; do
    if [ -f /tmp/ready.flag ]; then
        echo "File detected"
        exit 0
    else
        echo "Attempt $n: still waiting"
    fi
    sleep 1
    n=$((n+1))

done
