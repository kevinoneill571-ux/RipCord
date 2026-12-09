# RipCord: tape stop for audio tracks

A Max for Live **audio effect**. Drop it on any audio track, return track, or the master.

## Install
Drag `RipCord.amxd` onto an audio track in Live (or into your User Library to keep it).

## Controls
| Control | What it does |
|---|---|
| **PULL** | Starts the tape stop. Automatable and MIDI-mappable. |
| **HOLD** switch | Off (default): click PULL to turn it on, click again to turn it off. On: the stop runs only while you hold the mouse down. |
| **SPIN UP** switch | Off (default): releasing PULL snaps back to live audio. On: the tape speeds back up, then fades into the live audio. |
| **Stop** | How long the stop takes, synced to tempo: 2 Bar to 1/32 (assumes 4/4). |
| **Curve** | Speed curve for both stop and spin-up. 0 (12 o'clock) changes speed at an even rate. Turn down for a gentle start that speeds up at the end; turn up for a sharp start that eases out. |
| **Up Rate** | How long the spin-up takes, independent of Stop. Greyed out when SPIN UP is off. |
| **Drive** | One-knob tape saturation, level-compensated. |
| **Dry/Wet** | Blends the original signal with the processed signal. |

If you pull again during a spin-up, the tape slows down again from its current speed instead of jumping.

## How it works
Incoming audio is written into a ~20 s circular "tape" buffer. When PULL engages, a read head starts
at the write position and slows from 1x to 0x along the Curve setting. Pitch drops
naturally, a filter darkens the signal as it slows, and the last few percent of the stop fades out
so nothing clicks or sticks as DC.

## Files
- `RipCord.amxd`: the device
- `ripcord.genexpr`: the DSP source (same code that's inside the device's gen~)
- `build.py`: rebuilds the .amxd from the gen code (`python3 build.py`)
- `RipCord.maxpat`: same patch as a plain Max file
- `tools/simulate.py`: Python model of the DSP, used to test for clicks and render the demos
- `demo/`: offline renders at 120 BPM: 1-bar stop, a spin-up over 1/2, a release mid-stop, and a re-pull during spin-up, at three Curve settings (down / mid / up)
