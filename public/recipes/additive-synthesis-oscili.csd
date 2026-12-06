<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; SPDX-License-Identifier: MIT-0

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSHarmonics[] = fillarray("harmonic1", "harmonic2", "harmonic3", "harmonic4",
                          "harmonic5", "harmonic6", "harmonic7", "harmonic8",
                          "harmonic9", "harmonic10", "harmonic11", "harmonic12",
                          "harmonic13", "harmonic14", "harmonic15", "harmonic16")
giDefaults[] = fillarray(1, 0.35, 0.18, 0.09, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
maxalloc("AdditiveVoice", 16)

/** Play a short phrase when running as a standalone file. */
instr Session
  if chnget:i("interactive") == 0 then
    chnseti(giDefaults, gSHarmonics)
    schedule("AdditiveVoice", 0.00, 0.65, cpsmidinn(60))
    schedule("AdditiveVoice", 0.75, 0.65, cpsmidinn(64))
    schedule("AdditiveVoice", 1.50, 0.85, cpsmidinn(67))
  endif
endin

/**
 * Start a held voice with a distinct instance number for each key.
 * @param p4 MIDI note number.
 */
instr NoteOn
  iMidi = p4
  iInstance = nstrnum("AdditiveVoice") + iMidi / 1000
  schedule(iInstance, 0, -1, cpsmidinn(iMidi))
endin

/**
 * Release the matching held voice.
 * @param p4 MIDI note number.
 */
instr NoteOff
  iMidi = p4
  iInstance = nstrnum("AdditiveVoice") + iMidi / 1000
  ; Queue the release so a fast key-up follows the pending key-down.
  eventi("i", -iInstance, 0, 0)
endin

/**
 * Sum sixteen independent oscillators at integer multiples of the pitch.
 * @param p4 Fundamental frequency in Hz.
 */
instr AdditiveVoice
  iHz = p4
  kWeights[] = chngetk(gSHarmonics)
  kWeights = kWeights * (0.05 / max(1, sumarray(kWeights)))

  aSum  = oscili(interp:a(kWeights[0]),  iHz)
  aSum += oscili:a(interp:a(kWeights[1]),  2 * iHz)
  aSum += oscili:a(interp:a(kWeights[2]),  3 * iHz)
  aSum += oscili:a(interp:a(kWeights[3]),  4 * iHz)
  aSum += oscili:a(interp:a(kWeights[4]),  5 * iHz)
  aSum += oscili:a(interp:a(kWeights[5]),  6 * iHz)
  aSum += oscili:a(interp:a(kWeights[6]),  7 * iHz)
  aSum += oscili:a(interp:a(kWeights[7]),  8 * iHz)
  aSum += oscili:a(interp:a(kWeights[8]),  9 * iHz)
  aSum += oscili:a(interp:a(kWeights[9]), 10 * iHz)
  aSum += oscili:a(interp:a(kWeights[10]), 11 * iHz)
  aSum += oscili:a(interp:a(kWeights[11]), 12 * iHz)
  aSum += oscili:a(interp:a(kWeights[12]), 13 * iHz)
  aSum += oscili:a(interp:a(kWeights[13]), 14 * iHz)
  aSum += oscili:a(interp:a(kWeights[14]), 15 * iHz)
  aSum += oscili:a(interp:a(kWeights[15]), 16 * iHz)

  aEnvelope = linsegr(0, 0.012, 1, 0.055, 0)
  aOut = aSum * aEnvelope
  out(aOut, aOut)
endin
</CsInstruments>
<CsScore>
i "Session" 0 0
f 0 2.5
e
</CsScore>
</CsoundSynthesizer>
