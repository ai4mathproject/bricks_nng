# Natural Number Game for Lean4Bricks

[中文](README.md) · [Play](https://ai4mathproject.github.io/bricks_nng/) · [Lean4Bricks engine](https://github.com/ai4mathproject/lean4bricks)

The game contains **84 exercises**. The nine upstream worlds retain all 79 published levels, and an original Proof Workshop adds five bilingual exercises. After solving selected levels, compare worked proofs or save your proof and try another. Write proofs with blocks, line by line, or in a Lean code editor. A pinned Lean4Bricks engine checks the proofs in a WebAssembly worker on the player's own device.

## Run locally

Install Node.js 24 or later and elan, then run:

```sh
npm ci
npm start
```

Open [the local game](http://127.0.0.1:4176/). The initial build fetches and verifies the compiler and standard-library assets. Subsequent builds reuse them. Use `PORT=4200 npm start` to choose another local port.

## Author a level

Each of the [84 levels](Game/Levels) is a Lean module. For example, [Tutorial 2](Game/Levels/Tutorial/L02rw.lean) uses `challenge%` to declare the theorem and its reference proof. Edit `blocks` for the palette and `hints` for the teaching prompts. Use `solutions` for named alternative proofs and `tacticExamples` for checked before-and-after examples. Keep the ID when revising a level to preserve its link and saved progress.

Register a new module in its [world](Game/Worlds), then include the world in [Game/Course.lean](Game/Course.lean). [Game/Library.lean](Game/Library.lean) declares which definitions and theorems each level offers. The [environment](Game/Environment.lean) can reuse an earlier level's proof as a named theorem. The [readings](Game/Readings.lean) supply the mathematical introductions.

`npm run course:build` exports the typed course with Lake. `npm test` checks its structure. `npm run test:wasm` checks the proofs and induction examples in their actual browser environments. Native Lean is needed to build the game; the published site is entirely static.

English is the upstream source language. The German, French, Italian, Korean, Brazilian Portuguese, Russian, Ukrainian, and Chinese catalogs carry the upstream translations. The Chinese edition includes revised lesson text, hints, and reference notes. The original translations remain available for comparison. [Translation layout and credits](i18n/courses/README.md)

```sh
npm test
npm run test:wasm
npm run build
```

The first command checks the published inventory, block coverage, and locale data. The Wasm suite checks every canonical block proof and every positive and negative code fixture. The Power World epilogue uses the original game's story assumption; the interface records it as a story completion.

## Serve the build

Publish the contents of `dist/` on an HTTPS static host. The build includes a cross-origin-isolation compatibility worker for GitHub Pages. Hosts that support custom headers can send `Cross-Origin-Opener-Policy: same-origin` and `Cross-Origin-Embedder-Policy: require-corp` directly. Both the proof checker and course progress run locally in the browser.

Adapted from [NNG4](https://github.com/leanprover-community/NNG4/tree/6dfc8b9a46b1e6d7bf928b0e1c8fe86d9f377e37). Course code retains the studio's [GPL-3.0 license](LICENSE), and the upstream content retains its [Apache-2.0 license](course/LICENSE-NNG4). See [source credits](course/CREDITS.md).
