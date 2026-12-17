# REPORT.md — Format Laporan Akhir

Setiap penyerahan memakai format ini. Tanpa format ini, laporan dianggap belum lengkap.

```
STATUS: selesai | selesai-sebagian | terblokir

APA YANG BERUBAH
- <file>: <perubahan 1 baris>

KRITERIA
[x] <kriteria 1>
[x] <kriteria 2>
[ ] <kriteria 3 — alasan belum>

DIUJI (ada perintah + hasil)
- `<perintah>` -> <ringkasan hasil, exit code>

HANYA DIKOMPILASI / DIBACA (belum dijalankan)
- <bagian>

BELUM DILIHAT / BELUM DIUJI
- <bagian> — alasan: <...>

RISIKO & ASUMSI
- <asumsi yang dipakai, efeknya kalau salah>

LANGKAH USER (1–3 baris, bisa dicopy)
1. <perintah>

BLOCKER (jika ada)
- Butuh: <tepat apa>
- Sudah dicoba: <jalur 1, 2>
- Rekomendasi: <opsi terbaik>
```

## Aturan

- Jangan menulis "sudah diuji" jika perintah tidak dijalankan pada versi file terakhir.
- Jangan menyamarkan kegagalan dengan kata "seharusnya", "idealnya", "mestinya".
- Kalau output panjang, tempel 20 baris terakhir **utuh** + exit code.
- Kalau ada bagian yang belum selesai, tetap sertakan artefak yang bisa dijalankan.
