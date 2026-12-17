# TASK BRIEF (paste & isi setiap memulai tugas)

```
TUGAS: <satu kalimat: hasil akhir yang bisa diamati>
KONTEKS: <repo/folder, bahasa, versi runtime, perintah build/test bila ada>
LINGKUNGAN: <OS, apakah ada network/DB/browser, batasan mesin, tidak boleh install apa>
OUTPUT: <file/perilaku yang diharapkan; mis. 1 file tanpa dependency, atau patch minimal>
KRITERIA SELESAI:
  1. <perilaku utama yang bisa diuji>
  2. <edge case / error yang harus ditangani>
  3. <pemeriksaan yang harus dijalankan + output yang harus ditempel>
BATASAN: jangan menambah fitur/refactor/dependency di luar kriteria.
WAKTU: <opsional: batas putaran atau menit>
```

## Contoh terisi

```
TUGAS: Tool CLI `csvstat` yang mencetak jumlah baris, kolom, dan 3 nilai terbanyak per kolom.
KONTEKS: repo kosong, Node 20, tanpa dependency eksternal, test pakai `node --test`.
LINGKUNGAN: Linux, tanpa network saat runtime, file input bisa 50 MB.
OUTPUT: satu file `csvstat.mjs` + `csvstat.test.mjs`.
KRITERIA SELESAI:
  1. `node csvstat.mjs data.csv` mencetak ringkasan benar untuk file berpemisah koma & titik-koma.
  2. File tidak ada / kosong / kolom tidak rata -> pesan error jelas, exit code 2.
  3. `node --test` lulus; tempel outputnya.
BATASAN: tanpa dependency, tanpa membaca seluruh file ke memori sekaligus.
```

## Kalimat pemicu autopilot (tambahkan di akhir brief)

```
Kerjakan sampai kriteria 1–3 terpenuhi mengikuti AUTOPILOT.md.
Jangan berhenti untuk meminta konfirmasi kecuali benar-benar terblokir (kredensial/akses).
Di akhir, laporkan dengan format REPORT.md.
```
