#!/bin/bash

for f in ~/linux-lab/*.log; do
    jumlah=$(wc -l < "$f")
    echo "$f: $jumlah baris"
done
