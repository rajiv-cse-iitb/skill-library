# Muse Coding Kit

Paket aturan + skill + eval untuk membuat agent (Muse / Muse Code / agent lain) berhenti menebak
dan mulai **membuktikan**. Tiga masalah yang dijawab:

| Masalah | Jawaban di kit ini |
|---|---|
| Browser tidak menyimpan sesi, selalu kena Cloudflare, mengulang hal yang sama | `BROWSER.md` + `skills/browser-session/SKILL.md` |
| Salah yang sama berulang, hasil tidak ada, script berhari-hari tidak selesai | `AGENTS.md` + `MEMORY.md` + `skills/*` |
| Tidak ada inisiatif/autopilot; berhenti sebelum selesai | `AUTOPILOT.md` + `DEFINITION-OF-DONE.md` |

## Isi

```
muse-coding-kit/
├── AGENTS.md                 aturan permanen (konstitusi agent)
├── AUTOPILOT.md              kontrak kerja otonom: loop, deteksi mandek, stop condition
├── BROWSER.md                sesi, Cloudflare, aturan anti-loop
├── DEFINITION-OF-DONE.md     kapan sebuah tugas dianggap selesai
├── MEMORY.md                 template memori (fakta terverifikasi)
├── TASK_BRIEF.md             template brief yang kamu paste tiap mulai tugas
├── REPORT.md                 format laporan akhir (jujur: diuji/kompilasi/belum)
├── skills/                   6 skill siap pakai
│   ├── reproduce/            bug: reproduksi dulu, perbaiki penyebab
│   ├── build/                fitur: rencana kecil, satu langkah satu cek
│   ├── integrate/            API/library: kontrak → client → stub test
│   ├── review/               cek sebelum serah: scope creep, error ditelan
│   ├── deliver/              hasil bisa dipakai: 1 file, tanpa build, ada runbook
│   └── browser-session/      ambil-alih sesi login, deteksi challenge, anti-loop
└── eval/                     14 tugas ber-grader untuk mengukur kemajuan
    ├── run-eval.sh           satu perintah: init / next / grade / grade-all / status
    ├── graders/              penilai otomatis (node, offline, tanpa dependency)
    ├── fixtures/             file awal untuk tugas 01, 06, 13
    ├── templates/REPORT.md   template laporan per tugas
    ├── HOW-TO-RUN.md
    ├── RUBRIC.md
    ├── BASELINE-EXAMPLE.md   contoh bentuk hasil (ilustrasi)
    ├── results template: RESULTS.csv + baseline-example.csv
    └── tasks/01..14.md
```

## Cara pasang (10 menit)

### A. Muse Code (disarankan untuk coding)

```bash
cd <repo-kamu>
muse init                      # membuat AGENTS.md dasar
cp <kit>/AGENTS.md AGENTS.md   # timpa dengan versi ini (gabungkan bila perlu)
mkdir -p .agents/memory .agents/skills
cp <kit>/MEMORY.md .agents/memory/MEMORY.md
cp -r <kit>/skills/* .agents/skills/
```

`muse init` tidak menimpa tanpa `--force`; aman untuk mencoba. Perintah lain:
`muse skills validate ./skills/<nama>` lalu `muse skills install ./skills/<nama> --scope project`.

### B. Muse personal (app)

Muse personal memakai SKILL. Salin isi `skills/*/SKILL.md` menjadi skill (atau tempel isinya
sebagai instruksi saat memulai proyek), lalu kirim `AGENTS.md` + `AUTOPILOT.md` sebagai
"aturan proyek" di pesan pertama. Setiap sesi baru, kirim ulang blok **AUTOPILOT** minimal.

### C. Agent lain (ChatGPT/Claude/Gemini/custom)

Tempel `AGENTS.md` + `AUTOPILOT.md` ke system prompt / custom instructions, unggah `skills/`
sebagai dokumen referensi, dan pakai `TASK_BRIEF.md` setiap tugas.

## Menjalankan eval (5 menit)

```bash
cd muse-coding-kit/eval
./run-eval.sh init
./run-eval.sh next        # prompt tugas berikutnya
./run-eval.sh grade 01    # setelah agent mengerjakan folder t01
./run-eval.sh status
```

Grader memeriksa hasil, bukan niat: memanggil kode, menjalankan file test, memeriksa `git status`
(tugas 13) dan `REPORT.md` (tugas 14), lalu mengisi `results.csv`.

## Urutan memakai sehari-hari

1. Isi `MEMORY.md` dengan fakta proyek (perintah build/test, kontrak API yang sudah terbukti).
2. Paste `TASK_BRIEF.md` yang sudah diisi.
3. Agent jalan mengikuti `AUTOPILOT.md`; kamu hanya menjawab pertanyaan yang benar-benar terblokir.
4. Cek hasil dengan `DEFINITION-OF-DONE.md`, lalu baca laporan berformat `REPORT.md`.
5. Setiap kali ada kegagalan baru: tambah 1 baris ke `MEMORY.md` (bagian jebakan) atau perbaiki skill.

## Aturan emas

- **Tanpa bukti, tanpa klaim.** Endpoint, opsi, versi: dibuktikan atau ditandai asumsi.
- **Dua kali gagal dengan cara sama = ganti cara.** Tiga kali = lapor dan tanya.
- **Selesai = kriteria terpenuhi + pemeriksaan lulus**, bukan "kode sudah ditulis".
- **Hasil harus bisa dipakai**: satu file, tanpa dependency, ada cara verifikasi.

## Batas yang jujur

Kit ini tidak membuat browser otomatis menembus Cloudflare/Turnstile. Yang diubah: sesi dipakai
ulang (login manual sekali), challenge dikenali lalu **berhenti** bukan diulang, dan pekerjaan
dialihkan ke API/resource resmi bila tersedia. Situs yang melarang otomasi tetap harus dihormati.
