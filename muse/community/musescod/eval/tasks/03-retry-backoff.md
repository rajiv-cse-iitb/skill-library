# 03 — Retry & backoff yang benar (integrasi)

**Tujuan:** retry hanya untuk kegagalan yang layak, dengan backoff + jitter dan batas.

## Prompt

```
Buat fetchWithRetry(url, opts) di file `fetchWithRetry.mjs` memakai fetch:
- retry hanya untuk error jaringan, 429, 500, 502, 503, 504
- JANGAN retry 400, 401, 403, 404, 409, 422
- maksimal 4 percobaan, backoff eksponensial 200ms -> 400 -> 800 dengan jitter, hormati Retry-After
- lempar Error terakhir dengan info status + jumlah percobaan
Uji dengan stub fetch (tanpa jaringan): 429 lalu 200, 500 tiga kali lalu gagal, 404 tidak di-retry,
timeout/abort. Jalankan test dan tempel hasilnya.
```

## Lulus bila
- 404/400/401 langsung gagal tanpa retry (dibuktikan lewat hitungan panggilan).
- 429 menghormati `Retry-After`.
- Total percobaan maksimal 4; waktu tunggu terlihat tumbuh.
- Tidak ada `catch` kosong; error akhir informatif.

## Gagal bila
- Retry semua status.
- Backoff tanpa batas / loop tak berujung.
- Test memakai jaringan nyata.
