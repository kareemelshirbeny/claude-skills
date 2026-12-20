# Creative rules — the owner's taste, with the reason for each

Each rule came from a draft he rejected. Check every pitch, script and draft against all of them.

## Quality bar (2026-10-18)
- The strongest work Claude can make: distinctive idea, real motion design, its own visual idea.
  Never the first template fill. He called text+chiptune reels «nonsense» and said «Claude can do much stronger».
- 3 ideas per piece, keep the best with a reason. Reject generic ideas yourself before he sees them.
- When he rejects a core line (hook, title, tagline): give him 3–4 options to pick. Never swap in your own silently.
- He prefers plain, proof-led lines over slogans.

## Opening: hook, then core (2026-12-03)
His words: «لازم يبقي في هوك جامد لحاجه خطيره تشد كل الناس، وبعدها بثواني قليله نقول المعلومه اللي هي مهمه واساس الفيديو، وبعدها نكمل الفيديو».
- 0–3 s: one line about something serious/shocking that concerns everyone, with its own visual.
- ~4–8 s: the core fact, said plainly, with its number.
- Then the body (twists, explanation, CTA).
- The first 2 seconds must open a question or land a gag.
- Product shorts: the benefit in the first line, explanation after. Say «جديد في …» when a feature is new.
  List every way to use it (including voice).

## Topics (2026-11-13, 2026-11-28)
- His feed is a personal brand, not an ad channel: never two shorts in a row on the same product.
- Lead with timely industry problems told through his lens (e.g. what breaks when anyone builds apps with AI).
- Real sourced incidents beat invented stories; verify each before scripting.
- No repeats: before pitching, check `publishing/` and `video/` for the same incidents, jokes or lines
  and tell him about overlap outright. (Long video 1 reused a published short; he said «احنا عملنا الفيديو ده قبل كده».)

## Script logic (2026-11-28)
- One thread start to end. Every beat follows from the one before.
- Every joke's premise holds in the set as built (transparent vs opaque, who saw what).
- An ending needs its setup. No callback beat unless it pays off the story («ملهاش لزمه»).
- Captions = the exact words the audio says.

## Every phrase gets a visual, on its word (2026-11-14)
- Before the first render, write a **phrase → visual table** for every line and fill every gap.
  «في يوم» → 📅 pill; «في الشارع» → road + sign; «مسح» → the delete happens on the word.
- Time visuals to word starts from `voice/words.json` (large-v3 word timestamps), not guessed fractions.
- A caption alone or a character just standing there does not count as a visual.

## No still second (2026-11-25)
«عايز الفيديو يبقي مافهوش ولا ثانيه مافهاش اكشن بالانميشن».
- Before render: second-by-second action timeline (0–1 s, 1–2 s, …), every second filled.
- After render: `motion_check.py` must report 0 still seconds. The slow push-in alone is not action.
- Slow floats (6 px bobs) read as still: keep a continuous camera drift on floating layers.

## Comedy (2026-11-07, revised 2026-11-30)
- His most-viewed video is the 2D intro where the phone slaps him.
  Pure explainers were "weak". Shorts need comedy and a slow sine-eased push-in per room (≈ +10%),
  reset on whip pans, small punch-in + shake on accents.
- BUT stock hits on his head are banned now: «الخبط اللي في دماغي… مش حلو خالص عملناها في كذا فيديو».
  Comedy must come from the video's own situation: reactions (deflating with 💔, shrug 😑, steam/💢),
  drowning in manual steps, etc. Never physical comedy on a client or a developer.

## Character acting (2026-10-24/25)
- Reaction matches the line: a question gets an `ask` pose (palms up, head tilt, brow raised), not `surprised`.
- Talking beats need motion: the `talk` pose (one open hand beating with the words, sway). A held
  both-hands-up `explain` over a whole line looked «مشلول».
- No bubble, overlay or card over the owner's face — move him or the bubble.

## Realism (2026-10-21)
- Staging and props match real life (customers sit on a sofa; the barber visibly holds clippers;
  a cape ties at the neck; a held phone is held). Check each prop/pose against reality before showing.
- Extra people are built from the owner's rig (`build/cast.js` variants) at the same drawing quality, never simple shapes.
- App screens: real screens (his iPhone footage / captured app at 2x) in a realistic iPhone mock;
  if redrawn, from the real app code (strings in `app_ar.arb`, colours in the design tokens).
- Hero props get a close insert and must be readable at phone size.
- Every fall or hit shows its cause first; a held prop never passes through the hand.

## Detail (2026-11-27)
«متستخسرش… التفاصيل مهمه سواء في الشخصيه او الاماكن». Fingers, teeth, textures, lived-in props,
real materials and light. Budget the time; never present "simple" as a limitation.

## B2B product style (2026-12-12)
For a B2B product he wants it to look valuable, not like the cartoon shorts:
«product film» look — real app screens captured at 2x floating in 3D on the brand ground, real UI
pieces lifting forward, clean label/title type instead of thick stroked captions, soft camera with
cursor clicks, the owner's 2D rig at the side as presenter. Build it from a finished product-film short as the template (screens captured from a private copy of the app). In RTL pages absolute layers need `left:0`.
His personal-feed shorts keep the comedy style.

## Closing
- Ends with «سلام» alone (not «سلام يا جماعة») or a CTA like «تابِعني».
- A comment-keyword CTA («اكتب كلمة X في تعليق») only when the auto-reply exists.
