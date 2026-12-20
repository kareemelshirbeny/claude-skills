# Build — 2D animation rendered frame by frame

## Folder layout (`WS/video/<slug>/`)
```
pitch.md  script.md  captions.md
voice/    lines.tsv gen.py ear2.py check.py proc.sh vk_local.py words.py · raw/ vk/ proc/ · pick.json words.json transcripts.json check.md
audio.py  sfxlib.py  mix.py  motion_check.py
build/    build.js head.js sets.js cast.js caps.js scenes.js · timing.json stills/ silent.mp4
review/   make.py template.html → review.html
publish/  publish.mjs
```
Output: `WS/out/<slug>/` → `video-upload.mp4` (master), `video-share.mp4`, `video-youtube.mp4`, `cover.png/jpg`.

## Tools
- Node + puppeteer-core (`~/.cache/claude-pptr/node_modules/puppeteer-core`, or `PUPPETEER_CORE`),
  chrome-headless-shell from `~/.cache/puppeteer` (falls back to Google Chrome).
- `/opt/homebrew/bin/ffmpeg`, python3 + numpy + PIL.
- Fonts: `WS/brand/assets/fonts/IBMPlexSansArabic-{Bold,Medium}.ttf`.
- earshot MCP (sound judging): `critique`, `timeline`, `measure`, `sfx_render`.

## the owner's 2D rig — `WS/brand/assets/character/2d/`
`character.svg` + `character-rig.js`; README there has the full API, parts, pivots, colours.
```js
const rig = the owner2D.mount(el, { svgText, viewBox, width, height, tee, badge, auto:true, seed:7 });
rig.timeline([{t:0,pose:'idle'},{t:.15,pose:'wave',dur:.6}]); rig.update(t); rig.talk(t, env, {thr:.07}); rig.gazeTo(t,x,y,hold)
```
Poses: idle, point-right/left, wave, thumbsup, armscrossed, think, explain, surprised, laugh, tap, plus
custom ones in past scenes.js (`ask`, `talk`). Deterministic in t — safe to seek any frame.
Wide gestures: mount with `viewBox:'-300 0 1600 1600'`. Lip-sync: `rig.talk` with the take's envelope
(RMS per 1/30 s ÷ p95), which `audio.py` writes into timing.json.
Extra people: `build/cast.js` `variant(svg, opts)` (hair, skin, clothes, hijab, seated legs…).
Reusable pieces in past shorts: realistic iPhone mock (`head.js`), backgrounds `bg('grid'|'studio')`,
living room (`sets.js livingBg`), pills/cards/bubbles, the slap/POW/stars from the most-viewed intro.

## Frame contract
`build.js` assembles `frame.html` (1080×1920, RTL, `#cam > #world > .room…`, `#host`, `#cap`), injects
rig + `TM` (timing.json) + head/sets/caps/scenes, and exposes `window.draw(t)`. Every visual is a pure
function of t (eases in head.js: eIO, eO, eI, eBack, seg). Captions in caps.js: `[text, start, end]`,
`[[highlight]]` in yellow #FFBD39, white 92px with 14px black stroke, cut on word starts.

## Steps
1. **Timing + audio**: `python3 audio.py` → copies picked takes to `voice/proc/`, places lines (gaps
   0.18/0.45 s), computes marks from `words.json` (`W(k,'word',frac)` warns when a word isn't heard),
   writes `build/timing.json`, `voice/voice.wav`, `voice/sfx.wav` (SFX from `sfxlib.py`, on beats,
   never over a word). Re-run after any take change.
2. **Stills first**: `node build/build.js --stills=1.0,2.9,4.6,…` → `build/stills/*.png`. Look at them
   (Read the PNGs): face covered? prop readable? visual on its word? Fix before the full render.
3. **Full render**: `node build/build.js --full` (30 fps → `build/silent.mp4`, cover frame at `TM.COVER`
   → `out/<slug>/cover.png`). Run it in the background; it takes minutes.
4. **Motion**: `python3 motion_check.py build/silent.mp4` → must say `0 still second(s)`.
5. **Mix**: `python3 mix.py` → `voice/mix.wav`: voice −16 LUFS, SFX 11 dB under, TP −1.5,
   every 1-s speech window ≥ −24 LUFS.
6. **Mux + deliverables**:
```bash
O=$WS/out/<slug>
ffmpeg -y -v error -i build/silent.mp4 -i voice/mix.wav -map 0:v -map 1:a -c:v copy -c:a aac -b:a 192k -shortest -movflags +faststart $O/video-upload.mp4
ffmpeg -y -v error -i $O/video-upload.mp4 -c:v libx264 -crf 27 -preset slow -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart $O/video-share.mp4
ffmpeg -y -v error -i $O/video-upload.mp4 -c:v libx264 -crf 26 -preset slow -c:a aac -b:a 160k -movflags +faststart $O/video-youtube.mp4   # must be < 10 MB for the Studio upload; raise crf if not
ffmpeg -y -v error -i $O/cover.png -q:v 3 $O/cover.jpg
```
7. **Sound check**: earshot `critique` on video-upload.mp4 (+ `timeline` for SFX sync). Its
   "music presence: critical" is the no-music rule — report it as a style choice, not a defect.
8. **Read-back of the final mix**: transcribe the master once; captions must match what is said.

## Self-review before the review page
Phrase→visual table all filled · 0 still seconds · no face covered · hook ≤3 s, core by ~5–8 s ·
every claim in the sources table · captions = spoken words · loudness numbers · props real.
