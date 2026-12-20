#!/usr/bin/bash

backup_file() {
    [ -n "$1" ] && cp "$1" "/tmp/$(basename "$1").bak" && echo "Backed up to /tmp/$(basename "$1").bak" || echo "Error: Missing file path. Usage: $0 <file_path>"
}

backup_file "$1"
