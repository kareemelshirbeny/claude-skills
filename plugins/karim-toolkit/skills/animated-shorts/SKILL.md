---
name: animated-shorts
description: Make a new 2D animated short (Reel/TikTok/YouTube Short) for the owner's pages, end to end, in the owner's cloned voice — topic pitch with exact hook lines, script, voice takes checked by two ears, 2D character animation rendered frame by frame, motion and sound checks, one review page, then publishing to Facebook, Instagram (+trial reel), TikTok draft and YouTube after the owner's OK. Use whenever the owner asks for a new video for his pages, or says «عايز فيديو جديد», «اعمل فيديو», «فيديو 2D», «شورت جديد», «ريل جديد», «فيديو ينزل على صفحاتي», «فكرة فيديو», «انشر الفيديو», or asks to continue/fix a short under karim-elsherbiny/video/. Also for a product short in the owner's voice. Not for 3D animation, paid ad campaigns or static posts.
metadata:
  version: 1.0.0
  created: 2026-12-20
---

# the owner 2D short — من الفكرة للنشر

Everything learned making the owner's 2D shorts (Oct–Dec 2026) in one place, so any
session can start a new video at once. Talk to the owner in Egyptian Arabic, plainly.

**Workspace:** `$SHORTS_WS`
(`WS` below). Every short lives in `WS/video/<slug>/`, its renders in `WS/out/<slug>/`,
its publish record in `WS/publishing/<date>-<slug>.md`.

## Reference files — load when the step comes

- `references/creative-rules.md` — **load before pitching or scripting.** Every taste rule
  the owner set, with why (hook→core, phrase visuals, no still second, comedy, realism, detail,
  topic variety, product shorts, B2B product-film style).
- `references/voice.md` — **load before writing voice lines.** the voice-clone TTS server, takes, the two
  STT ears, the spelling rules, his A/B listening.
- `references/build-2d.md` — **load before building.** Folder layout, the 2D rig, the render,
  audio/timing/mix, motion and sound checks, the final files.
- `references/publish.md` — **load only after the owner approves the final cut.**

## Hard rules (never break, each came from a rejection)

1. **No music, ever.** His cloned voice + sound effects only.
2. **the owner sees the real thing before approving**: one review page with the actual video,
   every line's audio, captions, script, sources. Never a summary.
3. **Nothing is published without his explicit OK in chat** for that video. Publish only
   through the API tool (`publish.mjs`), **never Meta Business Suite in a browser** (account risk).
4. **Every claim is true and sourced.** Dramatic framing yes, invented facts no.
5. **3 ideas per video**, each pitched with its exact hook line and core line, plus your pick and why.
6. **Never two videos in a row about the same product**; check `WS/publishing/` and `WS/video/`
   for repeats before pitching and say any overlap out loud.
7. **Pilot before batch**: one video approved before producing more of the same kind.
8. Never print tokens (`~/.config/shorts/*.json`).

## Workflow

### 0. Start (one batch)
```bash
WS=$SHORTS_WS
ls -t $WS/video | head -8; ls -t $WS/publishing | head -6
curl -s -m 3 "$(python3 -c "import json,os;print(json.load(open(os.path.expanduser('~/.config/shorts/speech.json')))['url'])")/health" || echo "SPEECH DOWN"
```
If the voice-clone TTS server is down, start it (your TTS server's start command, ~1 min);
still down → tell the owner they need to start the TTS server. Never make the video without his voice.
Also read the notes of the last 2–3 shorts for open picks still waiting on the owner.

### 1. Pitch (gate 1)
Load `references/creative-rules.md`. Research the topic (sourced, recent). Write
`WS/video/<slug>/pitch.md`: verified facts with sources, then 3 ideas, each with
**Hook (0–3 s)** and **Core (~5 s)** written as the exact spoken lines. Recommend one.
Ask the owner to pick. If he says «معرفش», pick the recommended one and go.

### 2. Scaffold
```bash
bash "$SKILL_DIR/scripts/new-short.sh" <slug>            # comedy/explainer 2D, copied from your last finished short
bash "$SKILL_DIR/scripts/new-short.sh" <slug> --from <a product-film short>   # B2B product-film style
```
Copies every pipeline script (voice, audio, mix, checks, build, review, publish) into the new
folder with the slug replaced; no outputs, no takes. Then rewrite `build/scenes.js`, `build/sets.js`,
`build/caps.js`, `audio.py` (line ids + marks), `review/make.py` (VIS table) for the new story.

### 3. Script
`script.md`: table `# | Voice | On screen` per line id (h1 hook, c1–c2 core, b1… body, x1 close),
then **Facts and their sources** table, then what we do NOT claim. Then the **phrase → visual
table** and the **second-by-second action timeline** (creative-rules). Logic check: one thread,
every beat follows, every joke's premise holds in the set as drawn.

### 4. Voice
Load `references/voice.md`. `voice/lines.tsv` → `gen.py` (2+ takes for risky lines) → `ear2.py`
→ `check.py` → respell what either ear heard differently → `proc.sh` → `words.py` → `pick.json`.

### 5. Build and check
Load `references/build-2d.md`. `audio.py` → stills (`build.js --stills=…`) and look at them →
`build.js --full` → `motion_check.py` (0 still seconds) → `mix.py` → mux → earshot `critique`.

### 6. Review page (gate 2)
`review/make.py` → publish the page as an artifact (private) and give the owner the link: video,
cover, frame sheet, per-line audio with both ears' read-back, A/B clips for any doubtful word,
captions per platform, sources. Ask only what needs his decision (take picks, wording).
Each fix round = a new draft on the same page; say what changed.

### 7. Publish (gate 3)
Only after the owner's OK in chat. Load `references/publish.md`.

### 8. Record
Write `WS/publishing/<date>-<slug>.md` (approval quote, files, every platform id/URL, what he
must finish by hand). Save a project memory note for the short (files, review URL, ids, open
picks), and add any new pronunciation he caught to the spelling memory (see voice.md).

## When the owner rejects something

Fix exactly what he flagged, then look for the same class of mistake elsewhere in the video.
If it is a new rule, add it to `references/creative-rules.md` (or voice.md) with the date and
his words, so the next session has it.

## Setup (what this skill expects)

- `SHORTS_WS`: the brand workspace with `video/`, `out/`, `publishing/`, `brand/assets/` (fonts, the
  character rig at `brand/assets/character/2d/`: an SVG plus a rig script with `mount / timeline / talk / gazeTo`).
- A voice-clone TTS server with `/v1/speak` and `/v1/transcribe`; url + token in `~/.config/shorts/speech.json`.
- `TTS_VENV`: a Python venv with transformers + torch for the second ear; mlx-whisper for word timestamps.
- Node + puppeteer-core + headless Chrome, ffmpeg, python3 + numpy + Pillow.
- `PUBLISH_LIB`: your Meta Graph / TikTok publishing wrapper; tokens in `~/.config/shorts/`.
- The first short's scripts are yours to write; every later one starts from `new-short.sh --from <last short>`.
