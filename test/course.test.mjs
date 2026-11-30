import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import test from 'node:test';
import { levels } from '../course/levels.js';
import { sourceByLevel } from '../course/sources.js';

const languages = ['de','en','fr','it','ko','pt-BR','ru','uk','zh'];
const data = new URL('../i18n/courses/data/',import.meta.url);
const json = name => JSON.parse(readFileSync(new URL(name + '.json', data), 'utf8'));
const manifest = json('structure');

test('all 79 published Natural Number Game levels appear in upstream world order', () => {
  assert.deepEqual(levels.map(l => l.id), [...sourceByLevel.keys()]);
  assert.deepEqual([...new Set(levels.map(l => l.world))].map(w => levels.filter(l => l.world === w).length), [8,5,9,10,11,6,11,10,9]);
  assert.equal(levels.length,79);
  for (const l of levels) {
    assert.ok(sourceByLevel.get(l.id).includes('/NNG4/blob/6dfc8b9a46b1e6d7bf928b0e1c8fe86d9f377e37/'));
    assert.ok(l.fixtures.valid.length && l.fixtures.invalid.length && l.theoremHeader.includes('brickChallenge'), l.id);
    const offered = new Set(l.blocks.flatMap(block => (block.args?.length ? block.args : ['']).map(arg =>
      block.code.split('{arg}').join(typeof arg === 'string' ? arg : arg.value))));
    for (const step of l.fixtures.valid[0].split('\n')) assert.ok(offered.has(step),l.id + ': ' + step);
  }
  assert.deepEqual(levels.filter(l => l.storyAxiom || l.prelude.includes('NNGStory')).map(l => l.id), ['power-10']);
});

test('nine catalogs belong exclusively to this course and retain English fallback keys', () => {
  assert.deepEqual(readdirSync(data).filter(f => f.endsWith('.json') && f !== 'structure.json').sort(), languages.map(k=>k+'.json').sort());
  assert.deepEqual(Object.keys(manifest.games),['nng']);
  assert.deepEqual(Object.keys(manifest.references),['nng']);
  assert.equal(Object.keys(manifest.worlds).length,9);
  assert.deepEqual(Object.keys(manifest.levels), levels.map(l => l.id));
  const english = json('en').text;
  const namespaces = new Set(['nng', ...Object.keys(manifest.worlds), ...Object.keys(manifest.levels)]);
  for (const entry of Object.values(manifest.levels)) assert.ok(english[entry.title]);
  for (const lang of languages) {
    const {text,review} = json(lang);
    for (const key of Object.keys(text)) {
      assert.ok(namespaces.has(key.split('.')[0]) && Object.hasOwn(english,key), key);
      assert.ok(typeof text[key] === 'string' && text[key].trim(),key);
    }
    for (const key of review) assert.ok(Object.hasOwn(text,key));
  }
});
