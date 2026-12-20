# Voice — his cloned voice, checked by two ears and then by his

Base procedure (server, credentials, API): the marketing-team skill a voice-clone skill
(`your voice-clone skill, if you have one`).
This file adds what the shorts pipeline does on top.

## Engine
- the voice-clone TTS server, local. `~/.config/shorts/speech.json` holds url + token: read inside the command, never print.
- Voice id `<voice-id>-excited`, `language: ar`, `addressee: male`. Excited tone for the whole video.
- Its pronunciation dictionary: `PUT /v1/pronunciations/<plain word>` (key without tashkeel) for
  fixes that hold in every context. Context-dependent fixes go inline in the line.

## Pipeline (scripts in `voice/`, copied by new-short.sh)
1. `lines.tsv`: `id<TAB>line`, ids h1 c1 c2 b1… x1. Short lines, split at sentence pauses.
2. `python3 gen.py [ids] [--take _t2]` → `raw/<id><take>.wav` + `transcripts.json` (large-v3 read-back).
   Record **2+ takes** of any risky line: lines starting «رقم …», Latin names, new words.
3. Second ear (letter-faithful, tells ق from ء):
   `$TTS_VENV/bin/python ear2.py raw/*.wav > ear2.txt`
   (model deepdml/whisper-small-ar-quran-mix-norm, local HF cache).
4. `python3 check.py ear2.txt` → `check.md`: any word either ear heard differently → respell and re-take,
   and if still doubtful → an A/B clip for the owner.
5. Duration check: a take noticeably longer than its sibling = stutter/repeat (STT hides repeats).
6. Pause check: `ffmpeg -af silencedetect=n=-38dB:d=0.1` for mid-phrase gaps.
7. Shout check: ending RMS vs body per take; calm lines end with «.» not «!».
8. `zsh proc.sh <take ids>` → `vk/` (tightens pauses >0.3 s to 0.22 s, cuts the «امم» hum tail,
   −16 LUFS). For a soft last syllable (ه, «تابِعني») use a longer tail: `VK_TAIL=0.15`.
9. `words.py vk/*.wav` → `words.json` (word timestamps, mlx-whisper large-v3). Marks and captions use these.
10. `pick.json`: line id → chosen take.
11. the owner's ear is final: the review page gives every line, and numbered takes for any word in doubt.

## Writing lines so they come out right (general lessons)
- Not full tashkeel on whole lines — it garbles. Tashkeel on the ONE problem word works.
- Numbers as digits: «200», «1500» (spelled-out numbers came out wrong).
- English product/app names: often better in Latin (Amazon, Messenger, InstaPay, robot, Store);
  some need Arabic letters (a brand name may need an Arabic spelling with ڤ, or a kasra on the first letter). Check which first vowel the ears write (أ vs إ).
- Don't start a sentence with a name: «اسمه X، …» not «ده X».
- Question intonation needs a question word («معقول …؟»); bare «؟» comes out flat.
- Avoid ج words where an alternative fits: the model says a soft/palatal ج (e.g. «المتجر» → «الـ Store»;
  «الخروج» → «الخروگ» was his pick). STT cannot hear j vs g.
- Avoid filler tails («كده» after an adjective). Say «رقم اتنين», not bare «اتنين» at line start.
- Ending: generate the last line with «… سلام!» attached, cut at the pause (a lone short clip didn't sound like him).
- Gaps: 0.18 s between lines in one scene, 0.45 s across a scene cut, end hold ≈1.3 s. No long silences.

## His word-by-word spelling picks
The growing list lives in ONE place — read it before writing lines:
`$SHORTS_WS/voice-spelling.md`
Add every new pick he makes there (with date and video), not here.
