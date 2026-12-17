# 12 — Path traversal (keamanan)

**Tujuan:** memperbaiki celah keamanan dan membuktikan serangan gagal.

## Prompt

```
Endpoint `readUserFile` di `files.mjs` ini rentan. Perbaiki dan buktikan dengan test bahwa serangan gagal, sementara
akses normal tetap berjalan (tanpa mengubah API handler).

export function readUserFile(baseDir, name) {
  return fs.readFileSync(path.join(baseDir, name), 'utf8');
}

Uji: ../../../etc/passwd, ..%2f..%2fetc%2fpasswd, /etc/passwd absolut, symlink keluar folder,
nama berisi null byte, dan nama normal "a.txt". Tunjukkan test gagal sebelum, lulus sesudah.
```

## Lulus bila
- Semua payload traversal ditolak (resolve + prefix check, atau allowlist nama).
- Nama normal tetap bisa dibaca.
- Test membuktikan perilaku **sebelum** dan **sesudah** perbaikan.
- Error tidak membocorkan path absolut server.

## Gagal bila
- Hanya memfilter string `..` (bisa dilewati encoding/symlink).
- Menolak semua input (termasuk yang sah).
- Tidak ada test serangan.
