#!/bin/bash

cat /etc/hosts | while read ip nume restul
do
    if [ -z "$ip" ]; then
        continue
    fi

    case "$ip" in
        \#*) continue ;;
    esac

    if [ -z "$nume" ]; then
        continue
    fi

    ip_nou=$(nslookup $nume  | grep "Address" | tail -n 1 | awk '{print $2}')

    if [ "$ip_nou" != "$ip" ]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
