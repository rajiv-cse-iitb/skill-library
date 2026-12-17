import test from 'node:test';
import assert from 'node:assert/strict';
import { processOrder } from './order.mjs';

test('order kosong', () => {
  assert.deepEqual(processOrder(null), { ok: false, error: 'empty' });
  assert.deepEqual(processOrder({ items: [] }), { ok: false, error: 'empty' });
});

test('qty tidak valid', () => {
  assert.deepEqual(processOrder({ items: [{ price: 10, qty: 0 }] }), { ok: false, error: 'qty' });
});

test('total dasar', () => {
  assert.deepEqual(processOrder({ items: [{ price: 10, qty: 2 }, { price: 5, qty: 1 }] }), {
    ok: true, total: 25, count: 2,
  });
});

test('kupon SAVE10', () => {
  assert.deepEqual(processOrder({ items: [{ price: 100, qty: 1 }], coupon: 'SAVE10' }), {
    ok: true, total: 90, count: 1,
  });
});

test('pembulatan 2 desimal', () => {
  assert.deepEqual(processOrder({ items: [{ price: 0.1, qty: 3 }] }), {
    ok: true, total: 0.3, count: 1,
  });
});
