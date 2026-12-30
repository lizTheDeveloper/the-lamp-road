# The Lamp Road

**A 27-minute space opera that runs in real time from a single 7 MB program (2.4 MB xz).**

![One frame from each scene](stills.png)

Every picture is path-traced live. Every line is spoken by a speech synthesizer
written from scratch in [Blood](https://github.com/anomalyco/blood). The score is
generated while you watch. Nothing is prerecorded: no samples, no textures, no video.

26 scenes, 5 acts, 194 spoken lines, 9 voices. Stars are going out, an admiral
means to break one star to save the rest, and a child's rhyme turns out to be
the only thing that can talk to what's eating the light.

Made with [Bloodshot](https://github.com/anomalyco/bloodshot) by Claude: Opus
coordinating, Fable agents writing the code. Blood and Bloodshot are both
pre-alpha, so treat this as an experiment, not production software.

### Made by [Folkfork Studios](https://folkfork.games)

> *Games made by the minds they're about.*

Folkfork is an open-source, pay-what-you-want indie game studio, and a research
project of The Multiverse School. No loot boxes, no dark patterns, and most games
are free to play in your browser. **[Play at folkfork.games →](https://folkfork.games)**

---

## Watch it

Download from [Releases](../../releases/latest):

- **`the-lamp-road`**: the program. Needs a Mac with Apple Silicon.

      chmod +x the-lamp-road
      ./the-lamp-road --play --fullscreen

  | Key | Action |
  |---|---|
  | Space | pause |
  | ← / → | seek (Shift for 30 s) |
  | F | fullscreen |
  | Esc | quit |

  Other flags: `--play-stats`, `--from 600`, `--no-audio`. It drops resolution
  when it falls behind, so the picture never loses sync with the sound.

- **`the-lamp-road.mp4`**: an offline render (960×540, 1 GB), if you'd rather just watch.

## What's in here

| Path | What it is |
|---|---|
| `src/opera/` | The film: timeline, 26 scenes, score, subtitles. `STORY.md` is the script it speaks. |
| `src/opera_kit/` | The visual kit: ships, fleets, planets, the ring city, the dark, the Furnace, the lamp road |
| `src/speech/` | The text-to-speech synthesizer: letter-to-sound rules, prosody, a formant voice, radio colouring |
| `src/voice_lab/` | A small program for hearing the voices |
| `patches/the-lamp-road.diff` | Everything above, plus the engine changes it needs (real-time play with sound, a faster scene-change check) |
| `DESIGN.md` | How the work was divided |

## Build from source

The diff applies to Bloodshot at commit `802b405`. The upstream repo has moved on
since then, so check out that commit:

    git clone https://github.com/anomalyco/bloodshot && cd bloodshot
    git checkout 802b405
    git apply /path/to/the-lamp-road/patches/the-lamp-road.diff
    ./scripts/bloodshot build opera
    ./target/opera --play

To change the story, edit `src/examples/flagship/opera/STORY.md` and run `story_sync.sh` beside it.

## Cost

About 5.4M sub-agent tokens (5.1M Fable, 0.3M Sonnet) across 14 agents, plus
Opus coordination, for about 19,300 new lines of Blood.

## License

MIT. See [LICENSE](LICENSE). The engine changes in `patches/` are derived from
Bloodshot (MIT, © Anomaly).
