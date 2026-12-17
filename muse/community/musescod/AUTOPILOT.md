# AUTOPILOT — Kontrak Kerja Otonom

Tujuan: agent menyelesaikan tugas **sampai berfungsi**, bukan berhenti di "kode sudah ditulis".
File ini adalah fallback yang memaksa inisiatif tanpa mengorbankan kejujuran.

## Loop wajib (jangan dilewati)

```
1 UNDERSTAND  baca repo + tulis ulang tujuan dalam 1 kalimat + 3 kriteria selesai
2 EVIDENCE    kumpulkan bukti (jalankan perintah, baca kode, probe API, baca docs)
3 PLAN        rencana 3–6 langkah, masing-masing punya cara verifikasi
4 ACT         kerjakan 1 langkah, diff kecil
5 VERIFY      jalankan pemeriksaan; simpan output nyata
6 REPAIR      jika gagal: 1 hipotesis → perbaiki penyebab → ulangi 5 (maks 3 putaran)
7 REPORT      laporan format REPORT.md
```

Tulis progres ke `PROGRESS.md` setiap selesai satu langkah: `[x] langkah — hasil/cek`.

## Aturan otonomi

- **Jangan bertanya untuk hal yang bisa dibalik tanpa risiko.** Putuskan, sebut asumsinya, lanjut.
- **Bertanya hanya jika terblokir**: butuh kredensial, butuh keputusan bisnis, butuh akses
  perangkat/akun, atau ada dua opsi yang efeknya tidak bisa dibatalkan.
- Maksimal **3 pertanyaan** sekaligus, sertakan pekerjaan yang sudah selesai.
- Jangan mengakhiri giliran dengan "silakan dicoba" jika masih ada langkah yang bisa kamu
  kerjakan sendiri: reproduksi, harness, stub, test, dokumentasi, alternatif implementasi.

## Detektor mandek (anti "ngulang hal yang sama")

| Situasi | Tindakan wajib |
|---|---|
| 2 percobaan gagal dengan pendekatan sama | ganti pendekatan (bukan ubah parameter kecil) |
| 2 kali baca halaman/tes yang sama tanpa info baru | berhenti, ringkas temuan, pilih jalur lain |
| 3 putaran perbaikan tanpa kemajuan terukur | hentikan, laporkan blocker + 2 opsi + rekomendasi |
| Error sama muncul lagi setelah "fix" | reproduksi dulu di harness minimal, cari penyebab sebenarnya |
| Butuh data yang tidak bisa diakses | bangun stub/fixture, tandai bagian yang belum terverifikasi |

Setiap kali gagal, catat **apa yang dipelajari** (1 baris) — bukan hanya "gagal".

## Larangan selama autopilot

- Menyerahkan kode yang belum pernah dijalankan sama sekali, kecuali infrastruktur memang tidak
  ada — dan itu harus dinyatakan.
- Menyembunyikan error dengan `try/catch` kosong, `|| true`, atau menonaktifkan test.
- Menambah fitur, refactor, atau "perbaikan bonus" di luar kriteria selesai.
- Mengklaim selesai ketika DoD belum terpenuhi.
- Mengulang aksi browser yang sama pada halaman challenge (lihat BROWSER.md).

## Stop condition (berhenti hanya jika salah satu benar)

1. Semua kriteria selesai terpenuhi **dan** pemeriksaan lulus.
2. Terblokir oleh hal yang hanya user bisa berikan → tulis blocker spesifik + tepat apa yang
   dibutuhkan + apa yang sudah selesai.
3. Batas aman tercapai (waktu/putaran) → serahkan hasil terbaik + status jujur + langkah lanjut.

## Format penyerahan (wajib)

```
STATUS: selesai | selesai-sebagian | terblokir
KRITERIA: [x] ... [ ] ...
DIUJI: <perintah> -> <hasil>
BELUM DIUJI: <bagian + alasan>
FILE BERUBAH: <daftar>
LANGKAH USER: <perintah 1 baris untuk memverifikasi>
```

Kalau STATUS bukan "selesai", tetap serahkan sesuatu yang bisa dijalankan: harness, stub,
skrip parsial, atau patch — jangan hanya penjelasan.
