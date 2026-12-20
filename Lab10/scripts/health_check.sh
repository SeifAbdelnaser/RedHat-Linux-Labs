#!/usr/bin/bash

check_service()
{
    systemctl is-active --quiet "$1" && echo "$1 is active" || echo "$1 is inactive or failed "
}
check_service "$1"
