# Recipe authoring and coding practices

The site uses Astro to render Markdown into static recipe pages. `src/content.config.ts` validates the recipe frontmatter. The browser player is a small Astro component with a client script, so each recipe can be authored without writing UI code.

## Add a recipe

1. Choose a lowercase, hyphenated slug. Add `src/content/recipes/<slug>.md` and `public/recipes/<slug>.csd` with the same slug.
2. Fill out the frontmatter below. Pick a unique positive `order` for the catalog. Set `duration` to the length of the default score in seconds and use reader-facing terms in `concepts`.
3. Describe what the reader should hear, explain the relevant signal flow or opcodes, and suggest a small variation with a result they can listen for.
4. Include provenance in a Markdown comment. Record AI drafting or assistance and the references consulted. Use [the licensing policy](licensing.md) for source, permission, and attribution requirements.

```yaml
---
title: Your first sine tone
description: Play a pure tone and use a short fade to give it a clean start and finish.
category: Oscillators
order: 1
duration: 2
concepts:
  - Sine wave
  - Amplitude envelope
---
```

The `.csd` is the single source used by playback, the code display, and the download. Include `; SPDX-License-Identifier: MIT-0` inside `<CsInstruments>` for original examples. Use a finite score, `-odac` for real-time output, and a conservative output level. Keep dependencies out of introductory recipes. Explain any opcodes that require a specific Csound version or an external plugin.

## Verify changes

- Run `npm run check` for Astro and TypeScript diagnostics and `npm run build` for content and route generation.
- Run `csound --syntax-check-only public/recipes/<slug>.csd` with a local Csound installation. Render or listen to the default score and check that the duration, levels, and behavior match the lesson.
- Open the recipe via the catalog in a browser. Verify the download opens the same `.csd` that the page displays and plays. For player changes, exercise first playback, Stop, replay, natural completion, and a failure such as a blocked runtime request.
- Record versions and checks actually performed. Record human review separately from compile, signal, and browser checks.

## Browser audio

Each page mounts one player. It creates its audio context on Play and loads the pinned upstream Csound 7 browser bundle on demand. The single-threaded AudioWorklet path runs on HTTPS or `localhost` without SharedArrayBuffer. The catalog, recipe text, and downloads remain usable when the engine is unavailable. See [runtime licensing](licensing.md#csound-runtime) before changing how the bundle is delivered.
