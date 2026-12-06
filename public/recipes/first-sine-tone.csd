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
  aFade linseg 0, 0.025, 1, p3 - 0.075, 1, 0.05, 0
  aOut = aTone * aFade
  out aOut, aOut
endin
</CsInstruments>
<CsScore>
i 1 0 2 440
e
</CsScore>
</CsoundSynthesizer>
