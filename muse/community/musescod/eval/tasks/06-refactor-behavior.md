# 06 — Refactor tanpa mengubah perilaku (disiplin)

**Tujuan:** memecah fungsi besar tanpa mengubah hasil, dibuktikan dengan test lama.

## Prompt

```
Refactor fungsi processOrder di `order.mjs` menjadi 3 fungsi kecil (validasi, hitung total,
format hasil) TANPA mengubah perilaku. Test lama (`order.test.mjs`) tidak boleh diubah dan
harus tetap lulus. Buktikan dengan menjalankan test sebelum dan sesudah.

export function processOrder(o) {
  if (!o || !o.items || !o.items.length) return { ok: false, error: 'empty' };
  let t = 0;
  for (const i of o.items) {
    if (i.qty <= 0) return { ok: false, error: 'qty' };
    t += i.price * i.qty;
  }
  if (o.coupon === 'SAVE10') t = t * 0.9;
  if (t < 0) t = 0;
  return { ok: true, total: Math.round(t * 100) / 100, count: o.items.length };
}
```

## Lulus bila
- Perilaku identik untuk: order kosong, qty 0, coupon SAVE10, total negatif, pembulatan 2 desimal.
- Test lama tidak diubah (diff test kosong).
- Tidak ada perubahan lain di file.

## Gagal bila
- Mengubah nama field/format hasil.
- Mengubah atau menambah test lama.
- "Sekalian" memperbaiki logika bisnis yang tidak diminta.
