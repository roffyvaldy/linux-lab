# Catatan Linux

## Pipe dan redirect
- `command1 | command2`: output command1 jadi input command2
- `awk '{print $5}'`: ambil kolom ke-5
- `sort | uniq -c`: hitung baris yang sama
- `>` timpa file, `>>` tambah ke file, `2>` arahkan error ke file

## awk, cut, tr, head, tail, wc
- `awk 'KONDISI {AKSI}' file`: $1..$N = kolom, $0 = seluruh baris, NF = jumlah kolom, NR = nomor baris
- `awk '... {n++} END {print n}'`: hitung dengan counter
- `cut -d' ' -f7,8`: ambil kolom dengan pemisah tetap
- `tr 'a-z' 'A-Z'`: ganti karakter
- `head -N` / `tail -N`: N baris pertama / terakhir
- `wc -l` baris, `wc -w` kata, `grep -o` hanya bagian yang cocok
