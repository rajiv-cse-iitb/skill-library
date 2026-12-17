# 10 — Migrasi data JSON (data + validasi)

**Tujuan:** transformasi skema lama → baru dengan data kotor, tervalidasi.

## Prompt

```
Input data.json berisi array user skema lama:
  { "id": 1, "full_name": "A B", "email": "A@X.COM ", "created": 1700000000, "tags": "a,b" }
Skema baru:
  { "id": "1", "firstName": "A", "lastName": "B", "email": "a@x.com", "createdAt": "ISO8601", "tags": ["a","b"] }
Buat migrate.mjs yang membaca data.json, menulis hasil ke `users.json` dan record gagal ke
`invalid.json`, serta mencetak ringkasan. Ketentuan:
- memvalidasi setiap record; record invalid dikumpulkan ke invalid.json beserta alasannya
- idempoten (menjalankan dua kali menghasilkan output identik)
- menangani: email kosong, nama 1 kata, tags kosong/null, created berupa string angka
- menulis report: jumlah ok/invalid
Uji dengan fixture yang memuat minimal 6 kasus kotor, jalankan, tempel hasil.
```

## Lulus bila
- Email di-trim + lowercase; nama 1 kata → lastName `""`.
- `created` string angka tetap jadi ISO valid; nilai tak terbaca → invalid dengan alasan.
- Dua kali jalan → output byte-identik.
- Ada hitungan ok/invalid yang benar.

## Gagal bila
- Record invalid membuat proses crash atau dibuang diam-diam.
- Output berbeda antar run (urutan/format tidak stabil).
- Tidak ada alasan pada invalid.json.
