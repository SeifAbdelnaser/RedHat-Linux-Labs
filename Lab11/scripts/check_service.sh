#!/usr/bin/bash

for Service in sshd firewalld chronyd docker; do
    if systemctl is-active --quiet "$Service"; then
        echo "$Service: Active "
    else
        echo "$Service: not Active "
    fi

done
