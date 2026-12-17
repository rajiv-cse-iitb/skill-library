# 08 — CLI dengan flag & exit code (tool)

**Tujuan:** membuat tool CLI kecil yang layak dipakai orang lain.

## Prompt

```
Buat CLI `wc2.mjs` (tanpa dependency) yang menghitung baris, kata, karakter:
  node wc2.mjs FILE [--lines] [--words] [--chars] [--json]
- tanpa flag: cetak ketiganya
- --json: cetak {"lines":n,"words":n,"chars":n}
- file tidak ada: pesan ke stderr, exit 2
- tanpa argumen / -h: cetak usage, exit 0 (untuk -h) dan 1 (untuk salah pakai)
- file besar: proses streaming, jangan baca seluruhnya ke memori
Tulis test (node --test) untuk 5 kasus: normal, --json, file tidak ada, -h, file kosong. Jalankan.
```

## Lulus bila
- Exit code sesuai kasus (0/1/2).
- `--json` valid dan bisa di-parse.
- Error ke stderr, bukan stdout.
- Test memakai file sementara, tidak bergantung isi folder.

## Gagal bila
- Semua exit code 0.
- Crash dengan stack trace untuk file tidak ada.
- Membaca seluruh file ke memori.
