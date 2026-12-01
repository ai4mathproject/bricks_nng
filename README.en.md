# Natural Number Game for Lean4Bricks

[中文](README.md) · [Play](https://ai4mathproject.github.io/bricks_nng/) · [Lean4Bricks engine](https://github.com/ai4mathproject/lean4bricks)

This repository contains all **79 exercises in the nine published worlds** of the Natural Number Game. Write proofs with blocks, line by line, or in a Lean code editor. A pinned Lean4Bricks engine checks the proofs in a WebAssembly worker on the player's own device.

## Run locally

Install Node.js 24 or later, then run:

```sh
npm ci
npm start
```

Open [the local game](http://127.0.0.1:4176/). The initial build fetches and verifies the compiler and standard-library assets. Subsequent builds reuse them. Use `PORT=4200 npm start` to choose another local port.

## Author a level

The [course entry point](course/levels.js) defines the tutorial and imports the remaining worlds. For example, `tutorial-2` includes the fixed Lean theorem, available blocks, hints, and passing and failing proof fixtures. Keep a level's ID when revising it so its links and local progress remain valid.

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
