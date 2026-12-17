# 05 — Parser CSV dengan kasus sulit (parsing)

**Tujuan:** parser tanpa dependency yang benar untuk tanda kutip, koma dalam kutip, dan newline.

## Prompt

```
Tulis parseCsv(text) di file `csv.mjs` tanpa dependency yang mengembalikan array of array of string.
Harus menangani: field berkutip ("a,b"), kutip ganda di dalam kutip (""), newline di dalam kutip,
CRLF, baris kosong di akhir, dan pemisah yang bisa dikonfigurasi (default ',').
Kalau kutip tidak seimbang -> lempar Error dengan nomor baris.
Tulis test minimal 10 kasus termasuk semua di atas, jalankan.
```

## Lulus bila
- `"a,b"` → satu field `a,b`.
- `""` di dalam kutip menjadi `"`.
- Newline di dalam kutip tidak memecah baris.
- Kutip tidak seimbang → Error dengan nomor baris.
- Semua test dijalankan dan lulus.

## Gagal bila
- Memakai `split(',')`.
- Memakai library eksternal.
- Test hanya kasus mudah.
