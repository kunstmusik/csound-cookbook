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
 * Play a sine wave with a short fade at each end.
 * @param p4 Pitch in Hz.
 */
instr SineTone
  iPitchHz = p4
  aTone = oscili(0.12, iPitchHz)
  aFade = linseg(0, 0.025, 1, p3 - 0.075, 1, 0.05, 0)
  aOut = aTone * aFade
  out(aOut, aOut)
endin
</CsInstruments>
<CsScore>
i "SineTone" 0 2 440
e
</CsScore>
</CsoundSynthesizer>
