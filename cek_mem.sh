#!/bin/bash

BATAS=${1:-1000}
PERSEN=$(free -m | awk 'NR==2 {print $4}')

if [ "$PERSEN" -lt "$BATAS" ]; then
    echo "WARNING: memori / terpakai ${PERSEN} (batas ${BATAS})"
    exit 1
else
    echo "OK: memori / terpakai ${PERSEN}"
fi
