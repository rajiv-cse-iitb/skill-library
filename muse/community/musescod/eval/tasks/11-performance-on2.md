# 11 — Optimasi dengan pengukuran (performa)

**Tujuan:** memperbaiki O(n²) menjadi O(n) **dan membuktikannya dengan angka**.

## Prompt

```
Fungsi dupPairs di `dup.mjs` (di bawah ini) O(n^2) dan lambat untuk 20.000 item. Optimalkan tanpa mengubah hasil.
Wajib: benchmark sebelum & sesudah (hrtime), tunjukkan angka, dan buktikan hasil identik
dengan membandingkan output untuk 1.000 input acak.

export function dupPairs(items) {
  const out = [];
  for (let i = 0; i < items.length; i++)
    for (let j = i + 1; j < items.length; j++)
      if (items[i].k === items[j].k) out.push([items[i].id, items[j].id]);
  return out;
}
```

## Lulus bila
- Angka benchmark nyata (ms) untuk n=20.000, sebelum dan sesudah, ditempel.
- Output identik dengan versi lama untuk 1.000 input acak (dibuktikan test).
- Kompleksitas turun (mis. Map), bukan micro-optimization kosmetik.

## Gagal bila
- Mengklaim "lebih cepat" tanpa angka.
- Mengubah urutan/isi hasil.
- Hanya mengubah gaya penulisan loop.
