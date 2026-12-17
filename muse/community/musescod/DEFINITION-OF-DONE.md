# DEFINITION OF DONE

Tugas selesai hanya jika baris yang relevan terpenuhi **dan** ada bukti yang ditempel.

## Umum (semua tugas)

- [ ] Diff hanya menyentuh hal yang diminta
- [ ] Tidak ada dependency/file/fitur tambahan tanpa alasan
- [ ] Pemeriksaan dijalankan, exit code + ringkasan output ditempel
- [ ] Laporan memakai format REPORT.md (diuji / hanya dikompilasi / belum dilihat)

## Bugfix

- [ ] Bug **direproduksi dulu** (test/harness yang gagal sebelum perbaikan)
- [ ] Perbaikan menyentuh penyebab, bukan gejala
- [ ] Reproduksi kini lulus + seluruh test lama tetap lulus
- [ ] Ada catatan "kenapa ini terjadi" di MEMORY.md (traps)

## Fitur

- [ ] Perilaku utama berjalan sesuai kriteria
- [ ] Minimal 2 edge case diuji (kosong/null, input salah, batas ukuran)
- [ ] Tidak ada perubahan pada perilaku lain (test lama lulus)
- [ ] Dokumentasi singkat cara pakai (1–5 baris)

## Script / tool CLI

- [ ] `--help` dan `--dry-run` ada (untuk aksi destruktif wajib `--dry-run`)
- [ ] Input salah → pesan jelas + exit code non-zero
- [ ] Exit code benar (0 sukses, !=0 gagal)
- [ ] Ada self-test/harness yang dijalankan
- [ ] Aksi berulang idempoten (tidak dobel efek)

## Integrasi API / library eksternal

- [ ] Kontrak (endpoint, payload, status code, auth) tercatat di MEMORY.md
- [ ] Timeout + retry terbatas (hanya untuk 429/5xx/jaringan, bukan 4xx logika)
- [ ] 401/403/404/409/429 ditangani dengan perilaku berbeda
- [ ] Diuji dengan stub server; request yang keluar sesuai kontrak
- [ ] Tidak ada kredensial di kode/log

## UI / halaman web

- [ ] Jalan tanpa build dan tanpa server (buka `file://` berfungsi)
- [ ] Tidak ada error di console
- [ ] Tampil wajar di lebar 360px dan 1280px
- [ ] Aksi utama bisa dicoba tanpa instruksi tambahan
- [ ] Catatan: tampilan tidak boleh diklaim "sudah dilihat" jika tidak dilihat

## Tugas browser / otomasi web

- [ ] Profil persisten, sesi bertahan
- [ ] Challenge terdeteksi → berhenti, bukan diulang
- [ ] Maksimal 2 percobaan per pendekatan
- [ ] Aksi tulis idempoten
- [ ] Bukti terakhir (screenshot/log) dilampirkan
