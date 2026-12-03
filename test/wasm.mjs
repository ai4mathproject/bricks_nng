import assert from 'node:assert/strict';
import { levels } from '../course/levels.js';
import { createNodeChecker } from 'lean4bricks/scripts/lean-node.mjs';
import { verifySmallStack } from 'lean4bricks/test/small-stack-wasm.mjs';
import { makeProofChecker } from 'lean4bricks/proof.js';
import { blocksFromSource, serializeSteps } from 'lean4bricks/ui/model.js';

const checker = await createNodeChecker();
const check = makeProofChecker(checker.check);
let count = 0;
try {
  for (const level of levels) {
    const reference = level.fixtures.valid[0];
    const steps = blocksFromSource(reference, level.blocks);
    assert.ok(steps.every(s => s.kind === 'brick'), level.id);
    const result = await check(level,serializeSteps(steps),undefined,{steps:steps.map(s => s.text)});
    assert.equal(result.completion, level.storyAxiom ? 'story' : 'proof',level.id);
    count++;
    for (const [command, initialCases] of Object.entries(level.inductionExamples || {})) {
      const example = await check(level,command);
      assert.ok(example.incomplete, level.id + ': ' + command);
      assert.deepEqual(example.goalStates,initialCases,level.id + ': ' + command);
      count++;
    }
    for (const example of level.tacticExamples || []) {
      const step = await check(level, example.command);
      assert.equal(step.ok, example.targets.length === 0, level.id + ': ' + example.command);
      if (example.targets.length) assert.ok(step.incomplete, level.id + ': ' + example.command);
      assert.deepEqual(step.goalStates.map(g => g.target), example.targets, level.id + ': ' + example.command);
      count++;
    }
    for (const [kind, samples] of Object.entries(level.fixtures)) for (const source of samples) {
      const judged = await check(level,source);
      assert.equal(judged.ok,kind === 'valid',level.id + ' ' + source + '\n' + JSON.stringify(judged.diagnostics));
      count++;
    }
    console.log(level.id + ' ✓');
  }
  console.log(levels.length + ' levels, ' + count + ' Wasm checks passed.');
} finally { await checker.dispose(); }

await verifySmallStack(levels.find(level => level.id === 'tutorial-1'));
