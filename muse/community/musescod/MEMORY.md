# MEMORY.md — Memori Proyek (indeks)

Aturan: **hanya fakta terverifikasi**, satu baris, plus sumber dan tanggal.
Kalau terbukti salah, hapus — jangan simpan tebakan.

## Indeks

- `project.md` — perintah build/test, arsitektur, konvensi
- `apis.md` — kontrak layanan eksternal yang sudah dibuktikan
- `traps.md` — jebakan, bug berulang, workaround, "kenapa begini"

## Fakta proyek

<!-- contoh format:
- Build: `npm run build` (Node 20) — diverifikasi 2026-11-20
- Test: `npm test` lulus 34/34 — diverifikasi 2026-11-20
- Auth memakai JWT di header Authorization: Bearer; refresh di /auth/refresh — docs resmi 2026-11-18
- DB lokal: SQLite `dev.db`, migrasi via `npm run db:migrate` — diverifikasi 2026-11-19
-->

## Preferensi user

<!-- contoh:
- PC spek rendah: hindari build berat, hasil sebaiknya satu file tanpa dependency
- Bahasa komentar & UI: Indonesia
- Tidak mau menjalankan server lokal; verifikasi harus bisa dilakukan dari file://
-->

## Jebakan yang sudah dibayar mahal

<!-- contoh:
- Pagination API mengabaikan `limit`; harus pakai `page` + `total` — diverifikasi 2026-11-21
- Endpoint X mengembalikan 200 dengan `{error:...}` di body; cek body, bukan hanya status
- Menjalankan `npm ci` menghapus patch lokal di vendor/
-->
