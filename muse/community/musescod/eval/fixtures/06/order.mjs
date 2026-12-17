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
