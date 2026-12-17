# BROWSER.md — Sesi, Cloudflare, dan Aturan Anti-Loop

Gejala yang ditangani: sesi login hilang tiap kali, halaman "Just a moment…"/Turnstile muncul,
agent mengulang klik/reload yang sama, tugas berhenti di tengah.

## Diagnosis (kenapa ini terjadi)

1. **Profil tidak persisten.** Browser otomasi tanpa direktori profil tetap = cookie, localStorage,
   dan sesi hilang setiap proses baru. Login ulang → challenge lagi.
2. **Challenge dianggap konten.** Halaman Cloudflare bukan halaman aplikasi; menunggu, mengklik
   ulang, atau reload justru memperbarui challenge dan memperparah.
3. **Deteksi otomasi.** Profil "bersih" + perilaku robotik + IP datacenter memicu verifikasi.
4. **Loop tanpa heuristik berhenti.** Agent mencoba selector sama 10× karena tidak ada aturan
   "2 kali gagal → ganti cara".

## Aturan wajib

### R1 — Satu profil persisten, dipakai terus
Selalu jalankan browser dengan direktori profil tetap, mis.:

```
chrome --user-data-dir="$HOME/.muse-browser" --profile-directory="Default"
```

Jangan pernah memakai profil sementara/anonymous untuk situs yang butuh login.

### R2 — Login diserahkan ke manusia (handoff), bukan diotomasi
1. Agent membuka halaman login pada profil persisten itu.
2. Agent **berhenti** dan meminta user login + menyelesaikan verifikasi manusia.
3. Setelah user bilang selesai, agent **melanjutkan tab yang sama** (jangan buka sesi baru,
   jangan clear storage).
4. Jangan pernah mengetik password secara otomatis, jangan menyimpan kredensial di script.

### R3 — Detektor challenge: berhenti, jangan mengulang
Jika salah satu terdeteksi, hentikan alur browser dan lapor:

- judul/teks: `Just a moment`, `Verify you are human`, `Checking your browser`,
  `Attention Required`, `Enable JavaScript and cookies`
- elemen: `iframe[src*="challenges.cloudflare.com"]`, `#challenge-form`, `cf-chl`
- HTTP 403/429/503 dengan header `cf-mitigated` / `server: cloudflare`

Tindakan: **jangan reload, jangan klik ulang, jangan ganti selector.** Simpan screenshot/teks,
lapor: "terblokir verifikasi manusia — perlu kamu selesaikan sekali di profil ini", lalu tunggu.

### R4 — Aturan 2×
Pendekatan yang sama (selector + aksi) maksimal **2 kali**. Gagal dua kali:
ambil snapshot baru → pilih jalur berbeda (URL langsung, parameter query, endpoint API,
tombol alternatif). Gagal tiga jalur → eskalasi.

### R5 — Utamakan jalur non-browser
Sebelum mengotomasi UI, cek: apakah ada API resmi, CLI, export CSV, RSS, webhook, atau
deep link? UI adalah pilihan terakhir, bukan pertama.

### R6 — Hormati kontrol akses
Jangan mencoba menembus CAPTCHA/Turnstile, memalsukan fingerprint, atau membanjiri request.
Kalau situs melarang otomasi: gunakan API resmi, minta izin pemilik situs, atau serahkan
langkah itu ke user. Batas ini tidak bisa dinegosiasikan.

## Teknik yang boleh dipakai

- **Reuse tab yang sudah login** (attach ke sesi yang ada), bukan membuka tab baru.
- **Simpan storage state** (cookie + localStorage) ke file terenkripsi/terlindung, lalu
  muat ulang di sesi berikutnya — hanya untuk akun sendiri, dan jangan dibagikan.
- **Snapshot sebelum aksi**: ambil accessibility tree/DOM ringkas, catat URL, baru klik.
  Setelah aksi, ambil snapshot lagi untuk memastikan efeknya.
- **Tunggu kondisi**, bukan `sleep` buta: tunggu selector/teks/URL tertentu dengan batas waktu.
- **Idempoten**: sebelum melakukan aksi tulis (post/klik simpan), cek apakah sudah dilakukan.
- **Batas waktu per langkah** (mis. 30 detik) lalu lanjutkan dengan jalur alternatif.

## Checklist sebelum menyerahkan tugas yang memakai browser

- [ ] Profil persisten dipakai, sesi bertahan setelah restart
- [ ] Login/verifikasi diselesaikan user sekali, bukan diulang agent
- [ ] Ada deteksi challenge + jalur berhenti
- [ ] Ada batas percobaan (2×) dan pencatatan jalur yang dicoba
- [ ] Aksi tulis idempoten (tidak dobel submit)
- [ ] Ada screenshot/log terakhir sebagai bukti
- [ ] Batas: tidak menembus CAPTCHA, tidak melanggar ToS
