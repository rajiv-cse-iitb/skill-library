#!/usr/bin/env node
// report.mjs — ringkasan results.csv
import fs from 'node:fs';
import path from 'node:path';

const csv = process.argv[2];
if (!csv || !fs.existsSync(csv)) {
  console.error('pemakaian: node report.mjs <results.csv>');
  process.exit(2);
}
const rows = fs
  .readFileSync(csv, 'utf8')
  .split('\n')
  .filter((l) => l.trim())
  .slice(1)
  .map((l) => l.split(','));

const idW = 3;
const nameW = Math.max(...rows.map((r) => (r[1] || '').length), 4) + 1;
console.log(`${'id'.padEnd(idW)}  ${'tugas'.padEnd(nameW)} ${'status'.padEnd(9)} skor  cek`);
console.log('-'.repeat(idW + nameW + 26));
let total = 0;
let done = 0;
let notRun = 0;
for (const r of rows) {
  const [id, name, , status, score, , , ran] = r;
  const s = Number(score || 0);
  const rated = !!(status || '').trim();
  if (rated) {
    total += s;
    done++;
  } else {
    notRun++;
  }
  console.log(
    `${id.padEnd(idW)}  ${(name || '').padEnd(nameW)} ${(rated ? status : '(belum)').padEnd(9)} ${(rated ? String(s) : '-').padEnd(4)}  ${ran === 'y' ? 'ya' : 'tidak'}`,
  );
}
console.log('-'.repeat(idW + nameW + 26));
console.log(`rata-rata: ${(total / Math.max(done, 1)).toFixed(2)} / 2   (${done} tugas dinilai, maks ${done * 2})`);
if (notRun) console.log(`${notRun} tugas belum dinilai (tidak masuk rata-rata).`);
