# 07 — Client API dari spesifikasi (integrasi)

**Tujuan:** membangun client dari kontrak tertulis, bukan dari tebakan.

## Prompt

```
Spesifikasi API internal (tanggal 2026-11-01):
  POST /v1/items
    Header: Authorization: Bearer <token>, Content-Type: application/json
    Body: {"name": string, "qty": number, "tags": string[]}
    201 -> {"id": string, "name": string, "qty": number}
    400 -> {"error": {"code": "invalid_body", "field": "qty"}}
    401 -> {"error": {"code": "unauthorized"}}
    409 -> {"error": {"code": "duplicate", "id": string}}
    429 -> Retry-After: detik

Buat client createItem(payload) di `api-client.mjs` memakai fetch, dan server stub (node:http) untuk test.
Wajib: 201 sukses, 400 melempar error berisi field, 409 melempar error berisi id,
429 menghormati Retry-After, 401 pesan jelas. Test 5 skenario itu, jalankan.
```

## Lulus bila
- Lima skenario diuji terhadap stub lokal (tanpa internet).
- Error membawa `code` dan detail sesuai spesifikasi.
- Ada timeout/abort; tidak retry 400/401/409.
- Token dari env, tidak di-hardcode.

## Gagal bila
- Mengarang field di luar spesifikasi.
- Retry semua error.
- Test butuh server eksternal.
