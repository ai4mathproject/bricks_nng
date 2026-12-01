// Refresh the upstream NNG dictionaries only when the course maintainer asks.
import { readFile, writeFile, readdir } from 'node:fs/promises';
const upstream = new URL('../node_modules/lean4bricks/i18n/courses/data/',import.meta.url);
const out = new URL('../i18n/courses/data/',import.meta.url);
const read = async name => JSON.parse(await readFile(new URL(name,upstream),'utf8'));
const save = (name,data) => writeFile(new URL(name,out),JSON.stringify(data)+'\n');
const source = await read('structure.json');
const worlds = Object.fromEntries(Object.entries(source.worlds).filter(([,v]) => v.game === 'nng'));
const levels = Object.fromEntries(Object.entries(source.levels).filter(([,v]) => Object.hasOwn(worlds,v.world)));
const groups = new Set(['nng',...Object.keys(worlds),...Object.keys(levels)]);
await save('structure.json',{games:{nng:source.games.nng},worlds,levels,references:{nng:source.references.nng}});
for (const name of await readdir(upstream)) {
  if (name === 'structure.json' || !name.endsWith('.json')) continue;
  const data = await read(name);
  const text = Object.fromEntries(Object.entries(data.text).filter(([key])=>groups.has(key.split('.')[0])));
  const readings = Object.fromEntries(Object.entries(data.readings || {}).filter(([key])=>groups.has(key.split('.')[0])));
  const editorial = Object.fromEntries(Object.entries(data.editorial || {}).filter(([key])=>groups.has(key.split('.')[0])));
  await save(name,{text,review:(data.review || []).filter(key=>Object.hasOwn(text,key)),
    ...(Object.keys(readings).length ? {readings} : {}), ...(Object.keys(editorial).length ? {editorial} : {})});
}
console.log('Updated the nine NNG course dictionaries from the pinned engine.');
