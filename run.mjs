// Node 24. These three small input files use plain fields without quoted commas.
import { DatabaseSync } from 'node:sqlite';
import { readFileSync } from 'node:fs';
import assert from 'node:assert/strict';
const db = new DatabaseSync(':memory:');
const read = name => readFileSync(new URL(name, import.meta.url), 'utf8').trim();
for (const table of ['tasks','sessions','ratings']) {
  const [header,...rows] = read(table+'.csv').split(/\r?\n/);
  const fields = header.split(',');
  assert(fields.every(x=>/^[a-z][a-z0-9_]*$/.test(x)));
  db.exec('CREATE TABLE '+table+' ('+fields.map(x=>x+(['task','item'].includes(x)?' TEXT':' REAL')).join(',')+') STRICT');
  const insert = db.prepare('INSERT INTO '+table+' VALUES ('+fields.map(()=>'?').join(',')+')');
  for (const row of rows) insert.run(...row.split(','));
}
const outputs = read('analysis.sql').split(';').filter(x=>x.trim()).map(x=>db.prepare(x).all());
assert.equal(outputs[0][0].counts_match,1);
assert(outputs[2].every(row=>row.responses===outputs[0][0].total));
outputs.forEach(rows=>console.table(rows));
db.close();
