---
name: reproduce
description: Untuk bug. Reproduksi dulu di harness minimal, perbaiki penyebab, buktikan hilang.
---

# Skill: reproduce

## Kapan
Ada laporan bug, error produksi, atau perilaku aneh. Juga wajib sebelum "memperbaiki" apa pun
yang belum terbukti rusak.

## Langkah

1. **Nyatakan bug dalam 1 kalimat yang bisa diuji**: "input X menghasilkan Y, seharusnya Z".
2. **Reproduksi**: tulis test/harness minimal yang **gagal** sekarang. Jalankan, tempel output.
   - Jangan menyentuh kode produksi sebelum ada reproduksi yang gagal.
   - Kalau tidak bisa direproduksi: kumpulkan 3 data (versi, input, log) lalu lapor "tidak
     tereproduksi" — jangan menebak perbaikan.
3. **Persempit**: bisect manual — matikan bagian demi bagian sampai penyebab minimal terlihat.
4. **Hipotesis 1 kalimat**, lalu buktikan dengan eksperimen kecil (bukan dengan membaca ulang).
5. **Perbaiki penyebab**, bukan gejala. Diff sekecil mungkin.
6. **Verifikasi**: reproduksi kini lulus **dan** seluruh test lama lulus. Tempel keduanya.
7. **Catat** penyebabnya di MEMORY.md bagian traps, 1 baris.

## Larangan
- Menambah `try/catch` untuk menyembunyikan error.
- Mengubah test agar lulus.
- "Memperbaiki" beberapa hal sekaligus sehingga tidak jelas mana yang bekerja.
- Mengklaim hilang tanpa menjalankan reproduksi lagi.

## Output
```
BUG: <1 kalimat>
REPRO: <file test + output gagal>
PENYEBAB: <1 kalimat>
FIX: <file:baris, ringkas>
VERIFIKASI: <output lulus + test lama>
```
