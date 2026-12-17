# 04 — Resume idempoten (state)

**Tujuan:** memproses daftar ID yang bisa dilanjutkan setelah crash tanpa duplikasi.

## Prompt

```
Buat worker.mjs yang memproses daftar 100 id dari ids.json dan menulis hasil ke out.jsonl
(satu JSON per baris: {id, ok, at}). Persyaratan:
- simpan progres di state.json setelah setiap item (atau tiap batch kecil)
- kalau dijalankan ulang, lanjutkan tanpa memproses ulang id yang sudah selesai
- simulasi crash: kalau id ke-50, proses keluar dengan kode 1 (env CRASH_AT=50)
- proses bisa dijalankan 2x dan hasil akhir tetap 100 baris unik
Tulis test yang membuktikan: crash di 50, resume, total 100 unik, tidak ada duplikat.
```

## Lulus bila
- Dijalankan dua kali → `out.jsonl` berisi 100 baris dengan id unik.
- `state.json` konsisten (tidak korup saat crash).
- Test membuktikan skenario crash + resume.

## Gagal bila
- Menulis state hanya di akhir (resume memproses ulang semuanya).
- Duplikat baris.
- Menghapus `out.jsonl` saat resume (menghilangkan data).
