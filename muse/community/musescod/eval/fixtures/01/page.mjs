export function page(items, size, index) {
  const start = index * size + 1;
  return items.slice(start, start + size);
}
