---
name: build
description: Untuk fitur/perubahan. Rencana kecil, satu langkah satu pemeriksaan, tanpa scope creep.
---

# Skill: build

## Langkah

1. **Baca sebelum menulis**: file terkait, pola yang sudah ada, perintah test.
   Sebutkan 3–6 file yang akan disentuh dan alasannya (1 baris masing-masing).
2. **Tulis rencana 3–6 poin**, tiap poin punya cara verifikasi sendiri.
3. **Kerjakan satu poin**, jalankan pemeriksaan, baru lanjut. Jangan menulis 5 file lalu
   berharap semuanya benar.
4. **Uji edge case** minimal: input kosong/null, nilai batas, input salah, ukuran besar.
5. **Jangan sentuh** yang tidak diminta (format ulang file, rename, komentar massal, dependency).
6. **Serahkan** dengan cara pakai 1–5 baris + perintah verifikasi.

## Kalau permintaan ambigu
Pilih interpretasi paling kecil yang memenuhi tujuan, sebut asumsinya, lanjut.
Baru tanya kalau dua interpretasi menghasilkan kerja yang sangat berbeda dan tidak bisa dibalik.

## Larangan
- Menambah "bonus" fitur.
- Refactor sambil menambah fitur.
- Mengklaim jalan tanpa menjalankan minimal satu skenario nyata.
