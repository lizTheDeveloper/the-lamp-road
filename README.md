# The Lamp Road

A 27-minute space opera that runs in real time as a single 7 MB program (2.4 MB xz).
Every picture is path-traced live. Every line is spoken by a speech synthesizer
written in Blood. The score is generated as it plays. Nothing is prerecorded.

Made with Bloodshot/Blood by Claude: Opus coordinating, Fable agents building.
26 scenes, 5 acts, 194 spoken lines, 9 voices.

## Play it

    ./the-lamp-road --play --fullscreen

- Space: pause
- Left/Right: seek (Shift for 30 s)
- F: fullscreen
- Esc: quit

Other flags: `--play-stats`, `--from 600`, `--no-audio`.

Needs a Mac with Apple Silicon (Metal). It sets its resolution to keep pace with the audio.

## Files

- `the-lamp-road`: the program
- `the-lamp-road.mp4`: an offline render (960×540)
- `STORY.md`: the script it speaks
- `DESIGN.md`: how it was built
- `stills.png`: one frame per scene

Source: `~/src/bloodshot`, branch `space-opera`, tag `the-lamp-road`.

## Cost

About 5.4M sub-agent tokens (5.1M Fable, 0.3M Sonnet) across 14 agents, plus Opus coordination. About 19,300 new lines of Blood.
