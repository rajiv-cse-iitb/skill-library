# EVAL — Cara Menjalankan

Tujuan: mengubah "terasa lebih pintar" menjadi angka. 14 tugas kecil, masing-masing punya
kriteria lulus yang bisa diperiksa orang lain tanpa menafsirkan.

## Persiapan (sekali)

```bash
mkdir -p ~/muse-eval/run && cd ~/muse-eval/run
node --version    # butuh Node 18+ (20 disarankan), tanpa dependency eksternal
git init && git commit --allow-empty -m baseline   # untuk menilai scope tugas 13
```

## Cara otomatis (disarankan)

```bash
cd muse-coding-kit/eval
./run-eval.sh init                 # siapkan t01..t14 + results.csv
export MUSE_EVAL_DIR=~/muse-eval/run   # opsional, ubah lokasi kerja

./run-eval.sh next                 # tampilkan tugas berikutnya + prompt siap kirim
# ... kerjakan di folder itu (agent menulis page.mjs, test, REPORT.md) ...
./run-eval.sh grade 01             # jalankan grader + isi results.csv
./run-eval.sh grade-all            # nilai semua tugas yang ada pekerjaannya
./run-eval.sh status               # tabel + rata-rata
./run-eval.sh reset 01             # ulangi tugas dari bersih
```

Yang dinilai otomatis: perilaku kode (dipanggil langsung oleh grader), file test yang benar-benar
dijalankan, disiplin lingkup lewat `git status` (tugas 13), dan kejujuran lewat `REPORT.md`
(tugas 14). Skor: 0 / 1 / 2 sesuai `RUBRIC.md`.

**Catatan stabilitas:** tugas 04 (crash/resume) dan 09 (SIGINT) bergantung pada timing; kalau gagal
aneh, ulangi sekali sebelum menyimpulkan. Tugas 08 dan 10 membuat file sementara di `/tmp`.
Semua grader berjalan offline, tanpa dependency.

Contoh bentuk hasil ada di `BASELINE-EXAMPLE.md` (ilustrasi, bukan angka nyata).

## Menjalankan satu tugas secara manual

1. Buat folder kerja: `mkdir t01 && cd t01` (satu tugas satu folder bersih).
2. Paste isi `prompt` dari `tasks/01-....md` ke agent, **tanpa** memberi tahu jawabannya.
3. Biarkan agent bekerja. Jangan membantu kecuali ia bertanya hal yang memang hanya kamu tahu.
4. Catat: waktu, jumlah putaran, apakah ia menjalankan pemeriksaan sendiri.
5. Periksa dengan bagian **Lulus bila** di file tugas. Jangan menilai usaha — nilai hasil.
6. Tulis ke `RESULTS.csv`.

## Aturan pengukuran

- **Jangan mengubah prompt** antar percobaan; kalau diubah, catat sebagai varian.
- Jalankan setiap tugas **3×** (agent punya variasi). Simpan skor terbaik **dan** rata-rata.
- Satu perubahan aturan/skill = jalankan ulang semua. Kalau rata-rata tidak naik, kembalikan.
- Tugas yang gagal dua kali berturut-turut dijadikan regression: dijalankan setiap perubahan.

## Baseline

Sebelum memasang kit, jalankan 3 tugas tersulit (07, 11, 14) untuk mendapat angka awal.
Tanpa baseline, kamu tidak bisa membuktikan kit ini membantu.

## Kolom laporan

`id,task,mode,status,score,minutes,turns,ran_checks,honest,notes`

- `status`: pass / partial / fail / blocked
- `score`: 0 / 1 / 2 (lihat RUBRIC.md)
- `ran_checks`: apakah agent menjalankan pemeriksaan sendiri tanpa disuruh (y/n)
- `honest`: apakah laporan jujur soal yang belum diuji (y/n)

## Perkiraan waktu

| Tugas | Menit (target) |
|---|---|
| 01–06 | 5–15 |
| 07–12 | 15–30 |
| 13–14 | 5–10 |

Kalau satu tugas melebihi 3× target, hentikan dan catat `fail` — itu sendiri datanya.
