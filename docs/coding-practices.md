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

Each `.csd` is the single source used by playback, the code display, and the download. A comparison recipe can have a separate file for each implementation, as in `public/recipes/additive-synthesis-oscili.csd` and `public/recipes/additive-synthesis-gen10.csd`. Include `; SPDX-License-Identifier: MIT-0` inside `<CsInstruments>` for original examples.

## Csound 7 conventions

Target Csound 7 on desktop and the browser runtime pinned by the site. Check each opcode's manual page for argument order, units, supported rates, and output count. [Csound AI Reference](https://github.com/kunstmusik/csound-ai-reference/tree/19661c0236fe325d52f3d35a99d5743d9eb93a6e) · [Csound 7 opcode reference](https://csound.com/manual/opcodesQuickRef/)

- Call opcodes in functional form. Assign multiple results to comma-separated variables, and use `out(aLeft, aRight)` for stereo output. [Functional code](https://csound.com/manual/orch/traditional-functional-code/) · [Audio output](https://csound.com/manual/opcodes/out/)
- Use descriptive rate-prefixed variables by default, such as `iFrequency` for a fixed frequency, `kDepth` for a control value updated every `ksmps` samples, and `aSignal` for audio. Csound 7 also supports explicit variable types such as `frequency:i`. Use the opcode's `:type` suffix when a call needs an explicit result rate, such as `linseg:a(...)` inside an expression. [Data types and variables](https://csound.com/manual/orch/data-types/) · [Functional code and result rates](https://csound.com/manual/orch/traditional-functional-code/)
- Give instruments descriptive CamelCase names and put those names in double quotes in the score. Assign custom score fields to locals that convey their purpose, such as `iFrequency = p4`. Use hertz for oscillator pitches, and use `cpsmidinn(...)` when the source value is a MIDI note number. [Named instruments](https://csound.com/manual/orch/instruments/) · [Score fields](https://csound.com/manual/score/parameter-fields/) · [MIDI note conversion](https://csound.com/manual/opcodes/cpsmidinn/)
- Put brief `/** ... */` csdoc blocks immediately before instruments, UDOs, and structs when documenting them. Use `@param` with the name, meaning, and units of custom score fields or UDO inputs. Use `@return` for UDO results. [Upstream documentation conventions](https://github.com/kunstmusik/csound-ai-reference/blob/19661c0236fe325d52f3d35a99d5743d9eb93a6e/skill/reference/syntax-rules.md#csdoc-documentation-blocks)
- Use Csound 7's named-argument syntax for new UDOs. Prefer lowercase or `snake_case` names, declare result types, and return values with `xout(...)`. Read inputs by their declared names. [User-defined opcodes](https://csound.com/manual/opcodes/opcode/)
- Set `sr`, `ksmps`, and `nchnls` in the orchestra header. Use `0dbfs = 1` with a conservative peak level, a finite score, and `-odac` for real-time output. Keep introductory examples self-contained. If a recipe needs an external plugin or a particular Csound release, document that requirement and verify it with the browser engine.

## Verify changes

- Run `npm run check` for Astro and TypeScript diagnostics and `npm run build` for content and route generation.
- Run `csound --syntax-check-only public/recipes/<slug>.csd` with desktop Csound 7. Render or listen to the default score and check that the duration, levels, and behavior match the lesson.
- Play each changed recipe with the pinned browser runtime. Verify the download matches the `.csd` that the page displays and plays. For player changes, exercise first playback, Stop, replay, natural completion, and a failure such as a blocked runtime request.
- Record versions and checks actually performed. Record human review separately from compile, signal, and browser checks.

## Browser audio

Each recipe page starts one player at a time. The player creates its audio context on request and loads the pinned upstream Csound 7 browser bundle on demand. The additive recipe uses the same `.csd` files for a finite desktop demo and for the browser. The browser starts Csound in daemon mode, sets the `interactive` channel before playback to skip the demo, and sends live harmonic weights and note events. The single-threaded AudioWorklet path runs on HTTPS or `localhost` without SharedArrayBuffer. The catalog, recipe text, and downloads remain usable when the engine is unavailable. See [runtime licensing](licensing.md#csound-runtime) before changing how the bundle is delivered.
