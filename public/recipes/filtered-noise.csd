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
  aNoise rand 0.24, 0.372
  aBand butterbp aNoise, p4, p5
  aEnv linseg 0, 0.005, 1, 0.095, 0.22, p3 - 0.1, 0
  aOut = aBand * aEnv
  out aOut, aOut
endin
</CsInstruments>
<CsScore>
; Instrument, start, duration, center frequency, bandwidth
i 1 0 1 1400 900
e
</CsScore>
</CsoundSynthesizer>
