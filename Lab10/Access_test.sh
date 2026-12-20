#!/usr/bin/bash

ls -l /etc/hosts && echo "Hosts file is accessible" || echo "Hosts file is missing or inaccessible"
