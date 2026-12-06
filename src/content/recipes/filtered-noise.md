---
title: Turn noise into percussion
description: Filter a burst of white noise and shape its decay into a short hit.
category: Filters
order: 3
duration: 1
concepts:
  - White noise
  - Band-pass filters
---

<!--
SPDX-License-Identifier: CC-BY-4.0
Provenance: AI-generated draft prose and original Csound example. The Csound manual pages linked below were consulted for opcode behavior.
-->

Listen for a quick, airy hit with a soft tail. A band-pass filter gives the noise its color, and an envelope gives the hit its shape.

## How it works

`rand` makes white noise. The fixed seed `0.372` makes the example repeatable. `butterbp` keeps a band of frequencies from that noise while lowering what falls above and below it. The score sets the center frequency to 1,400 Hz in `p4` and the bandwidth to 900 Hz in `p5`.

The `linseg` envelope reaches full strength in 5 milliseconds, falls most of the way in the next 95 milliseconds, then fades to silence over the rest of the note. The rapid drop gives the burst a distinct attack while leaving time for the quieter tail.

## Try it

In the score, change `1400` to `2400` and listen for a brighter hit. Set the bandwidth to `300` and listen for a narrower, more focused hiss. Change one value at a time to hear what each filter parameter does.

In the Csound manual, see [rand](https://csound.com/manual/opcodes/rand/), [butterbp](https://csound.com/manual/opcodes/butterbp/), and [linseg](https://csound.com/manual/opcodes/linseg/).
