# Natural Number Game translations

English is the source language. The pinned upstream game also supplies German, French, Italian, Korean, Brazilian Portuguese, Russian, Ukrainian and Chinese catalogs. The bundled resources preserve their original title, explanation and hint text where available. A missing translation falls back to the English entry. Fields marked for translation review retain that status in the source notes.

The engine reads `data/structure.json` plus the selected locale JSON. The structure records each level's world, reference text keys, hint anchors and theorem inventory. Locale files contain a `text` dictionary and a `review` list. Keep Lean identifiers and references intact when editing a translation.

The optional `readings` dictionary supplies course-authored translations for the inline lesson reader. It fills nine missing Chinese introductions, including the first three tutorial levels. Original notes keep the upstream text and its fallback language.

The `editorial` dictionary holds the course's revised Chinese lesson materials and reference entries. During play these take precedence over the upstream `text`. In the lesson notes, **对照上游原译** opens the archived version, with its original translations and review flags. Running the translation importer copies both versions from the pinned engine.

These resources are adapted from Kevin Buzzard, Jon Eugster and the NNG4 contributors. [Original translation catalogs and translator credits](https://github.com/leanprover-community/NNG4/tree/6dfc8b9a46b1e6d7bf928b0e1c8fe86d9f377e37/.i18n) · [Apache-2.0 license](../../course/LICENSE-NNG4)
