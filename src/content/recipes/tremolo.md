---
title: Shape a tone with tremolo
description: Use a slow oscillator to make a steady tone pulse in volume.
category: Modulation
order: 2
duration: 3
concepts:
  - Low-frequency oscillators
  - Amplitude modulation
---

<!--
SPDX-License-Identifier: CC-BY-4.0
Provenance: AI-generated draft prose and original Csound example. The Csound manual pages linked below were consulted for opcode behavior.
-->

Listen to the two notes in sequence. The first is steady. The second pulses four times per second while holding the same pitch.

## How it works

Two calls to `oscili` produce sine waves. The first runs at the audible pitch in `p4`. The other is a low-frequency oscillator, or LFO, whose rate comes from `p5`. The LFO swings between `-1` and `1`. The expression `0.5 + 0.5 * aLfo` moves that range to `0` through `1`.

The instrument subtracts this shifted LFO from `1` after scaling it by the depth in `p6`. At depth `0`, the gain stays at `1`. At depth `0.85`, the gain moves between `0.15` and `1`. The last multiplication applies a short fade at both ends of each note.

## Try it

In the second score event, change the modulation rate from `4` to `2` to slow the pulse. Change the depth from `0.85` to `0.25` to make the same pulse subtler. Depths from `0` to `1` keep the gain between silence and the original level.

In the Csound manual, see [oscili](https://csound.com/manual/opcodes/oscili/) and [linseg](https://csound.com/manual/opcodes/linseg/).
