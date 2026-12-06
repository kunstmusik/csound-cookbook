---
title: Your first sine tone
description: Play a pure tone and use a short fade to give it a clean start and finish.
category: Oscillators
order: 1
duration: 2
concepts:
  - Sine waves
  - Amplitude envelopes
---

<!--
SPDX-License-Identifier: CC-BY-4.0
Provenance: AI-generated draft prose and original Csound example. The Csound manual pages linked below were consulted for opcode behavior.
-->

Listen for a steady A that enters and leaves smoothly. The pitch is 440 Hz, so the waveform completes 440 cycles per second.

## How it works

The score line `i 1 0 2 440` starts instrument 1 at time zero and runs it for two seconds. Inside the instrument, `p3` is the note's duration and `p4` is the pitch in hertz.

`oscili` produces a sine wave at that pitch with a peak amplitude of `0.12`. With `0dbfs = 1`, a peak of `1` would reach digital full scale. `linseg` makes an envelope that rises over 25 milliseconds, holds, then fades out over the final 50 milliseconds. Multiplying by that envelope softens the abrupt edges that can cause clicks. `out` sends the same result to the left and right channels.

## Try it

Change `440` in the score to `220`. Halving the frequency drops the note by one octave. Restore `440`, then change the fade-out from `0.05` to `0.25` to hear a slower ending. Update `p3 - 0.075` to `p3 - 0.275` so the envelope still ends with the note.

In the Csound manual, see [oscili](https://csound.com/manual/opcodes/oscili/), [linseg](https://csound.com/manual/opcodes/linseg/), and [out](https://csound.com/manual/opcodes/out/).
