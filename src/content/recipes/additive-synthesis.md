---
title: Additive synthesis two ways
description: Build a tone from sixteen harmonics and compare an oscillator bank with a GEN10 wavetable.
category: Oscillators
order: 4
duration: 2.5
concepts:
  - Harmonics
  - Oscillator banks
  - Wavetable synthesis
---

<!--
SPDX-License-Identifier: CC-BY-4.0
Provenance: AI generated the lesson, both original Csound patches, and original browser controls. The Csound 7 manual pages linked below were consulted for opcode behavior. The keyboard interaction drew inspiration from the Csound Web IDE at revision 031b918a668209fd3802396c62fd35a151e1f0f8 (https://github.com/csound/web-ide/blob/031b918a668209fd3802396c62fd35a151e1f0f8/src/elements/midi-piano.tsx).
-->

## How the harmonic weights work

Each slider sets the relative level of one sine wave. The first harmonic is the fundamental, which sets the note's pitch. The second oscillates twice as fast, and the sixteenth oscillates sixteen times as fast. Both examples start with the same four harmonics, so try the same note and slider changes in each.

## Mix the oscillators as the note plays

The oscillator bank uses sixteen `oscili` calls per voice. Each call runs at its harmonic's frequency. The patch smooths the weights as you drag, then sums the results into one signal. This structure also gives you a place to change a partial's frequency or phase independently.

## Draw the waveform into a table

GEN10 sums those same harmonics into one stored cycle. Each voice uses a `phasor` at the fundamental frequency to read the table with `tablei`. A slider change rebuilds the waveform. The patch reads the previous and updated tables at the same phase and crossfades between them so edits can be heard on a held note without hard jumps. The table is shared across voices and only needs rebuilding when the weights change.

Both patches scale the sum of the harmonic weights to leave room for chords. The wavetable example uses `-10` to preserve those scaled weights when GEN10 writes the table.

Both downloads play a short phrase in desktop Csound 7. The website uses the same files and passes the slider values and keyboard notes to Csound while the patch runs.

## Try it

1. Leave only harmonic 1 up and play C4. Raise harmonic 2 while holding the note and listen for the octave joining the sound.
2. Turn harmonic 1 down and leave harmonic 2 up. Play the same key again and compare its pitch to the first tone.
3. Use the same weights in both examples. Then add a small amount of harmonic 16 and listen for the extra brightness.

See the Csound 7 manual for [oscili](https://csound.com/manual/opcodes/oscili/), [GEN10](https://csound.com/manual/scoregens/gen10/), and [ftgen](https://csound.com/manual/opcodes/ftgen/). The wavetable reader uses [phasor](https://csound.com/manual/opcodes/phasor/) and [tablei](https://csound.com/manual/opcodes/tablei/).
