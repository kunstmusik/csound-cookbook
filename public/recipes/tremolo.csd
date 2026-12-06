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

/**
 * Modulate the amplitude of a steady sine tone.
 * @param p4 Pitch in Hz.
 * @param p5 Modulation rate in Hz.
 * @param p6 Modulation depth from 0 to 1.
 */
instr TremoloTone
  iPitchHz = p4
  iRateHz = p5
  iDepth = p6
  aTone = oscili(0.12, iPitchHz)
  aLfo = oscili(1, iRateHz)
  aGain = 1 - iDepth * (0.5 + 0.5 * aLfo)
  aFade = linseg(0, 0.025, 1, p3 - 0.075, 1, 0.05, 0)
  aOut = aTone * aGain * aFade
  out(aOut, aOut)
endin
</CsInstruments>
<CsScore>
; Instrument, start, duration, pitch, modulation rate, depth
i "TremoloTone" 0   1   330 4 0
i "TremoloTone" 1.2 1.8 330 4 0.85
e
</CsScore>
</CsoundSynthesizer>
