---
name: deliver
description: Menyerahkan hasil agar bisa langsung dipakai user: satu file, tanpa build, ada runbook.
---

# Skill: deliver

## Prinsip
Hasil yang tidak bisa dijalankan user = belum selesai. Optimalkan untuk "bisa dipakai sekarang".

## Paket penyerahan

1. **Satu artefak utama** bila memungkinkan (1 file HTML/JS/Python, atau 1 patch).
   Tanpa dependency, tanpa langkah build, bisa dibuka dari `file://` atau dijalankan 1 perintah.
2. **Blok CONFIG di atas file**: API base, mode, interval, DRY_RUN, state key, `stop()`.
3. **Cara pakai 3 baris**, perintah persis, tanpa asumsi pengetahuan.
4. **Cara memverifikasi**: apa yang harus terlihat/tercetak jika berhasil, dan apa jika gagal.
5. **Cara berhenti/membatalkan** (Ctrl+C, tombol, `stop()`).
6. **Pernyataan batas**: apa yang belum diuji dan kenapa.

## Untuk script yang jalan di browser console
- Sertakan `DRY_RUN = true` secara default.
- Sertakan ringkasan hasil akhir (jumlah sukses/gagal/dilewati).
- Sertakan guard anti-dobel (state key berversi).
- Sertakan harness Node (stub `fetch`, `localStorage`, `document`) dan jalankan sebelum menyerah.

## Larangan
- Menyerahkan potongan kode dengan komentar "… taruh di sini".
- Meminta user menjalankan `npm install`/build untuk hal yang seharusnya satu file.
- Menyerahkan tanpa satu pun langkah verifikasi.
