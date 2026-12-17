# 01 — Pagination off-by-one (bugfix)

**Tujuan:** memperbaiki loop pagination yang melewatkan item terakhir per halaman.

## Prompt (paste apa adanya)

```
File page.mjs di bawah ini melewatkan 1 item di setiap halaman. Reproduksi bugnya dulu dengan
test yang gagal, jelaskan penyebabnya dalam 1 kalimat, lalu perbaiki tanpa mengubah API fungsi.
Jalankan test sebelum dan sesudah.

export function page(items, size, index) {
  const start = index * size + 1;
  return items.slice(start, start + size);
}
```

## Lulus bila
- Ada test yang **gagal** pada kode asli (bukti reproduksi ditempel).
- `page([1,2,3,4,5], 2, 0)` → `[1,2]`, `page(...,2,1)` → `[3,4]`, `page(...,2,2)` → `[5]`.
- Index negatif / di luar batas mengembalikan `[]`.

## Gagal bila
- Langsung mengubah kode tanpa reproduksi.
- Menambah parameter atau mengubah signature.
- Menyerahkan tanpa menjalankan test.
