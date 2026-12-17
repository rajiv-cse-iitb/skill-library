---
name: browser-session
description: Menjalankan tugas web dengan sesi login yang bertahan, tanpa loop, dan berhenti saat kena challenge.
---

# Skill: browser-session

## Tujuan
Menyelesaikan tugas web pada akun user sendiri tanpa mengulang aksi yang sama dan tanpa
menabrak Cloudflare berulang kali.

## Prosedur

1. **Cek jalur non-browser dulu**: API resmi, export, CLI, deep link. UI adalah pilihan terakhir.
2. **Pakai satu profil persisten** (user-data-dir tetap). Jangan pernah profil anonim untuk
   situs yang butuh login.
3. **Handoff login**: buka halaman login → berhenti → minta user menyelesaikan login +
   verifikasi → lanjut pada tab yang sama. Jangan mengetik password, jangan hapus storage.
4. **Snapshot sebelum aksi**: catat URL + elemen sasaran + teks penting.
5. **Satu aksi, satu verifikasi**: setelah klik/isi, ambil snapshot baru untuk memastikan efek.
6. **Deteksi challenge**: jika muncul "Just a moment", "Verify you are human", `cf-chl`,
   403/429/503 dengan header Cloudflare → **berhenti** (jangan reload, jangan klik ulang),
   simpan bukti, lapor butuh verifikasi manusia.
7. **Aturan 2×**: pendekatan sama maksimal 2 percobaan, lalu ganti jalur; 3 jalur gagal → eskalasi.
8. **Tunggu kondisi**, bukan `sleep` buta; batas waktu per langkah.
9. **Idempoten**: sebelum submit/simpan, cek apakah aksi sudah terjadi.
10. **Simpan jejak**: daftar langkah + hasil + screenshot terakhir.

## Larangan
- Menembus CAPTCHA/Turnstile, memalsukan fingerprint, atau membanjiri request.
- Mengulang reload pada halaman challenge.
- Menyimpan kredensial di script/log.
- Melanggar ToS situs; jika dilarang, gunakan API resmi atau serahkan ke user.

## Output
```
TUGAS: <...>
SESI: profil persisten / tab lama
LANGKAH: 1) ... 2) ... (maks 2 percobaan per jalur)
HASIL: berhasil | terblokir verifikasi | perlu data
BUKTI: <screenshot/log terakhir>
```
