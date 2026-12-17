---
name: review
description: Pemeriksaan sebelum menyerahkan. Deteksi scope creep, error ditelan, test dilemahkan, klaim palsu.
---

# Skill: review

Jalankan pada diff sendiri sebelum melapor. Perbaiki temuan, jangan hanya mendaftarnya.

## Checklist

**Lingkup**
- [ ] Semua file yang berubah terkait tugas?
- [ ] Ada file tak diminta, rename, format ulang, atau dependency baru?
- [ ] Ada "perbaikan bonus" yang tidak diminta?

**Kebenaran**
- [ ] Kasus kosong/null/undefined ditangani?
- [ ] Nilai batas (0, negatif, sangat besar) aman?
- [ ] Error dari I/O, jaringan, parsing ditangani (bukan ditelan)?
- [ ] Tidak ada `catch {}` kosong, `|| true`, atau `--force` untuk menyembunyikan masalah?
- [ ] Tidak ada test/assertion yang dilemahkan atau dihapus?
- [ ] Aksi berulang tidak menimbulkan efek dobel?

**Kebersihan**
- [ ] Tidak ada kredensial, token, path pribadi, atau data user di kode/log?
- [ ] Konsisten dengan konvensi repo (penamaan, struktur)?
- [ ] Tidak ada kode mati/komentar debugging tertinggal?

**Kejujuran**
- [ ] Setiap klaim "sudah diuji" punya perintah + output?
- [ ] Bagian yang belum dijalankan disebutkan?
- [ ] Asumsi disebutkan?

## Format temuan
```
[LINGKUP] src/a.ts:12 — menambah opsi tak diminta -> dihapus
[BUG] src/b.ts:88 — catch kosong -> log + rethrow
[UJI] belum menjalankan skenario 429 -> dijalankan, lulus
```
