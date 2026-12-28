#!/bin/bash

password=$(grep -oP 'Ari:.*?: \K.*' ~/tokens)
username="ari-feiglin"

case "$1" in
    *Username*) echo "$username" ;;
    *Password*) echo "$password" ;;
esac

