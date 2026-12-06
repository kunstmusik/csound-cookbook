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

instr 1
  aTone oscili 0.12, p4
  aLfo oscili 1, p5
  aGain = 1 - p6 * (0.5 + 0.5 * aLfo)
  aFade linseg 0, 0.025, 1, p3 - 0.075, 1, 0.05, 0
  aOut = aTone * aGain * aFade
  out aOut, aOut
endin
</CsInstruments>
<CsScore>
; Instrument, start, duration, pitch, modulation rate, depth
i 1 0   1   330 4 0
i 1 1.2 1.8 330 4 0.85
e
</CsScore>
</CsoundSynthesizer>
