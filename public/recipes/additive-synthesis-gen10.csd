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
giInitial[] = giDefaults * (0.05 / max(1, sumarray(giDefaults)))
giSize = 4096
giWaveA = ftgen(0, 0, giSize, -10, giInitial)
giWaveB = ftgen(0, 0, giSize, -10, giInitial)
giScratch = ftgen(0, 0, giSize, -10, 0)
gkBlend = init(0)
maxalloc("AdditiveVoice", 16)

/** Start the live table updater or play a standalone phrase. */
instr Session
  if chnget:i("interactive") == 0 then
    chnseti(giDefaults, gSHarmonics)
    schedule("AdditiveVoice", 0.00, 0.65, cpsmidinn(60))
    schedule("AdditiveVoice", 0.75, 0.65, cpsmidinn(64))
    schedule("AdditiveVoice", 1.50, 0.85, cpsmidinn(67))
  else
    schedule("UpdateWave", 0, -1)
  endif
endin

/** Rebuild the silent table and crossfade to it over 20 milliseconds. */
instr UpdateWave
  kWeights[] = chngetk(gSHarmonics)
  kPending = init(1)
  kTarget = init(0)
  iStep = 1 / (kr * 0.02)

  if changed2(kWeights) == 1 then
    kPending = 1
  endif
  if kPending == 1 && gkBlend == kTarget then
    kTarget = 1 - kTarget
    reinit BuildTable
    kPending = 0
  endif
  gkBlend += limit(kTarget - gkBlend, -iStep, iStep)
  igoto Done
  kgoto Done

BuildTable:
  iWeights[] = chngeti(gSHarmonics)
  iWeights = iWeights * (0.05 / max(1, sumarray(iWeights)))
  iNewWave = ftgen(giScratch, 0, giSize, -10, iWeights)
  iDestination = i(kTarget) == 0 ? giWaveA : giWaveB
  tableicopy(iDestination, iNewWave)
  tableigpw(iDestination)
  rireturn
Done:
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
 * Scan the composite wave using one phase ramp at the fundamental.
 * @param p4 Fundamental frequency in Hz.
 */
instr AdditiveVoice
  iHz = p4
  aPhase = phasor(iHz)
  aWaveA = tablei(aPhase, giWaveA, 1)
  aWaveB = tablei(aPhase, giWaveB, 1)
  aBlend = interp(gkBlend)
  aWave = aWaveA + aBlend * (aWaveB - aWaveA)
  aEnvelope = linsegr(0, 0.012, 1, 0.055, 0)
  aOut = aWave * aEnvelope
  out(aOut, aOut)
endin
</CsInstruments>
<CsScore>
i "Session" 0 0
f 0 2.5
e
</CsScore>
</CsoundSynthesizer>
