---
name: integrate
description: Untuk API/SDK/library eksternal. Kontrak dulu, client dengan retry & state, uji dengan stub.
---

# Skill: integrate

## Langkah

1. **Kumpulkan kontrak** (jangan menebak):
   - endpoint + method + auth + payload + contoh respons
   - arti status code (401/403/404/409/422/429/5xx)
   - rate limit / kuota, dan apakah idempoten
   Sumber: dokumentasi resmi, OpenAPI, kode SDK, atau probe langsung. Catat sumbernya.
2. **Simpan kontrak** ke `MEMORY.md` (satu baris per fakta + tanggal verifikasi).
3. **Desain client**:
   - timeout eksplisit (mis. 10 s) + abort
   - retry hanya untuk 429/5xx/error jaringan, dengan backoff + jitter, maks 3–5 kali
   - **jangan** retry 4xx logika (400/401/403/404/409/422)
   - hormati `Retry-After`
   - state persisten (cursor, id yang sudah diproses) agar bisa lanjut tanpa dobel
   - idempotency key bila API mendukung
4. **Uji dengan stub server lokal**: rekam request yang keluar, bandingkan dengan kontrak.
   Wajib ada skenario: sukses, 401, 429 lalu sukses, 500 lalu gagal bersih, timeout.
5. **Rahasiakan kredensial**: env var / file .env tidak di-commit, tidak di log, tidak di kode.

## Larangan
- Menebak nama field dari intuisi.
- Retry pada POST non-idempoten tanpa idempotency key.
- Menelan error menjadi `null` tanpa jejak.
- Loop tanpa batas saat rate limited.

## Output
```
KONTRAK: <ringkas + sumber>
CLIENT: <file>
UJI: <skenario + hasil>
BATAS: <yang belum diverifikasi, mis. endpoint produksi>
```
