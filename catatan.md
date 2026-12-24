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

## Lanjutan
- `sed -n '8p'`, `awk 'NR==8'`: tampilkan baris tertentu. `sed -n '3,5p'` untuk rentang
- `cut -d',' -f1,3`: potong kolom dengan pemisah tetap. `awk -F','` untuk pemisah koma dengan kondisi
- `tail -f`: ikuti file yang bertambah, hentikan dengan Ctrl+C
- `diff -u lama baru`: beda dua file, `-` lama `+` baru
- `jq '.kunci'`: ambil nilai dari JSON

## Monitoring: CPU, memori, disk, proses
- `uptime` + `nproc`: load average (1/5/15 menit) dibandingkan jumlah core
- `free -h`: lihat kolom `available`, bukan `free`
- `df -h`: ruang per partisi. `du -sh <folder>`: ukuran folder
- `du -h --max-depth=1 <folder> | sort -hr | head`: cari folder terbesar
- `top -b -n 1`, `ps aux --sort=-%mem`: proses paling berat
- `2>/dev/null`: buang pesan error

## awk: jebakan umum
- `>` di dalam `print` = redirect ke file, bukan perbandingan. Taruh perbandingan di bagian kondisi: `awk '$5+0>10 {print $5}'`
- `$5+0`: ubah teks seperti `56%` jadi angka 56
- `NR!=1` melewati baris judul, `&&` artinya dan
- `df -h /`: hanya partisi root

## Monitoring: jaringan, service, log
- `ip -br addr`, `ip route`: IP dan rute. `ss -tuln`: port mendengarkan, `-p` (sudo) tampilkan prosesnya
- `systemctl status/is-active <svc>`, `systemctl list-units --failed`
- `journalctl -u <svc> -n 20`, `-p err -b`, `--since "1 hour ago"`, `-f` (follow)
- Urutan cek: status → log → config
- File penting: /var/log (auth, syslog, apt), /etc (ssh, hosts, resolv, fstab), /proc (info real-time), `last`, `dmesg`

## Terbesar, terbanyak, terbaru = sort lalu head
- `ls -lh <folder> | sort -k5 -hr | head -3`: -k5 kolom ukuran, -h baca K/M/G, -r terbesar dulu
- `find ... -exec ls -lh {} \;` atau `find ... | xargs ls -lh`: sambung hasil find ke command lain
- `find ... -printf '%s %p\n' | sort -nr | head`: cetak ukuran (byte) dan path sendiri
- `ls`, `rm`, `cp` tidak membaca pipe, pakai `xargs`
- Di awk, perbandingan angka butuh angka murni: ukuran dalam byte, bukan `39K`

## cron
- `crontab -e` edit, `crontab -l` lihat. Jangan `crontab -r` (hapus semua tanpa tanya)
- Format: menit jam tanggal bulan hari-minggu command. `*/5` setiap 5, `1-5` rentang
- Pakai jalur lengkap, environment cron minimal
- `>> file 2>&1`: log stdout dan stderr (stderr diarahkan ke tempat stdout)
- Zona waktu server (UTC): 07:00 WIB = jam 00 UTC
- Cek: `journalctl -u cron`
- `free -m` baris Mem: kolom 7 = available (bukan kolom 4 = free)
