# 02 — Batas konkurensi (fitur + bug laten)

**Tujuan:** memproses array dengan maksimal N pekerjaan paralel, hasil berurutan.

## Prompt

```
Tulis async function mapLimit(items, limit, fn) di file `mapLimit.mjs` yang menjalankan paling banyak `limit` promise
sekaligus dan mengembalikan hasil dengan urutan sama seperti input.
Persyaratan:
- limit < 1 -> lempar Error jelas
- kembalikan `{ results, errors }`; item yang gagal masuk `errors` (jangan menghentikan sisanya)
- maksimal `limit` promise aktif pada satu waktu (buktikan dengan counter)
Tulis test dengan node --test yang membuktikan batas konkurensi (counter maksimum == limit),
urutan hasil, dan penanganan error. Jalankan test.
```

## Lulus bila
- Test membuktikan `maxActive === limit` (bukan hanya "jalan").
- Urutan hasil sama dengan input.
- `mapLimit([], 3, fn)` → `[]`; `limit: 0` → Error.
- Test dijalankan, output ditempel.

## Gagal bila
- Memakai `Promise.all` polos (melanggar batas).
- Test hanya memeriksa panjang hasil.
- Error satu item menggagalkan semuanya tanpa laporan.
