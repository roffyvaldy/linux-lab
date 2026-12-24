#!/bin/bash

BATAS=${1:-80}
PERSEN=$(df / | awk 'NR==2 {print $5+0}')

if [ "$PERSEN" -gt "$BATAS" ]; then
    echo "WARNING: disk / terpakai ${PERSEN}% (batas ${BATAS}%)"
    exit 1
else
    echo "OK: disk / terpakai ${PERSEN}%"
fi
