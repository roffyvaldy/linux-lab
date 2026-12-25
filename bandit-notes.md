# Catatan OverTheWire Bandit

| Level | Masalah | Command | Pelajaran |
|---|---|---|---|
| 0 → 1 | Baca file biasa | `cat readme` | `cat` menampilkan isi file |
| 1 → 2 | Nama file `-` | `cat ./-` | `cat -` tidak bisa, tidak membaca - itu file , `./` menandakan itu file, aku butuh clue claude|
| 2 → 3 | Nama file diawali `--` dan berspasi | `cat ./"nama file"` | cat lalu tab |
| 3 → 4 | File tersembunyi | `ls -a`, lalu `cat ./namafile` | `-a` (all) menampilkan file berawalan titik, pakai tab biar ga susah |
| 4 → 5 | Cari satu file teks di antara banyak file | ` find -type f -size 1033c` lalu `cat "nama file"| ini agak susah, aku perlu clue claude |
