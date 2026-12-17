# 09 — Shutdown yang bersih (konkurensi)

**Tujuan:** berhenti dengan rapi: selesaikan pekerjaan aktif, simpan state, keluar dengan kode benar.

## Prompt

```
Buat queue.mjs: worker pool dengan 4 worker memproses 50 job (masing-masing 100ms).
- SIGINT/SIGTERM: berhenti menerima job baru, selesaikan yang sedang berjalan, simpan state.json
  (job selesai + yang belum), lalu exit 0
- SIGINT kedua: exit 130 tanpa menyimpan (paksa)
- tidak boleh ada job diproses dua kali setelah resume
Tulis test yang mengirim SIGINT di tengah jalan, memeriksa state.json, lalu menjalankan ulang
dan memastikan total job selesai = 50 tanpa duplikat.
```

## Lulus bila
- State tersimpan saat SIGINT dan jumlah konsisten.
- Resume tidak menduplikasi job.
- Exit code 0 saat rapi, 130 saat paksa.
- Test benar-benar mengirim sinyal (bukan memanggil fungsi internal saja).

## Gagal bila
- `process.exit()` langsung (state hilang).
- Job diproses ulang setelah resume.
- Test tidak menguji sinyal.
