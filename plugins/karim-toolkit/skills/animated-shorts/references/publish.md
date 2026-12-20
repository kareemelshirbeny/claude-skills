# Publish — only after the owner's OK in chat for this exact cut

Quote his approval words in `publish/publish.mjs`'s header comment and in the publishing record.

## Accounts (ids are not secrets; tokens are — never print `~/.config/shorts/meta.json` / `tiktok.json`)
- Facebook page `<FB_PAGE_ID>` · Instagram `<IG_USER_ID>`
- TikTok open id `<TT_OPEN_ID>`
- YouTube channel `<YT_CHANNEL_ID>`
- Library: `$PUBLISH_LIB/meta.mjs` + `tiktok.mjs` (your Graph API / TikTok Content API wrapper)`

## Never
- Meta Business Suite (or any Facebook/Instagram page) in a browser: «متعملش حاجة على حساب الفيس من البراوزر… الحساب هيتقفل».
- IG resumable upload (rupload) for a trial: it ignores trial_params and posted a duplicate.
- `video_url` from Facebook/Instagram CDNs (error 2207076).

## Steps (`node publish/publish.mjs <cmd>` from `WS`, captions from `captions.md` sections)
1. Captions: `## TikTok`, `## Instagram / Facebook`, `## First comment` in captions.md, plus a YouTube title «… #Shorts».
2. IG needs a public `video_url`: serve the file through your own tunnel or signed URL
   (make sure no other scheduler publishes overdue posts when you start it).
   `node publish.mjs urltest`, fetch it, speed must be fine (≈200 KB/s+).
3. `fb` → Facebook reel id. `ig` → normal reel **and** trial reel (trial = non-followers only; every reel gets one).
   Calls are wrapped in retry on «fetch failed».
4. `tt` → TikTok inbox draft. A retry may leave 2 drafts. the owner finishes it on his phone: paste caption, AI label ON, publish.
5. YouTube: Studio in Chrome is allowed. Upload `video-youtube.mp4` (<10 MB). Confirm the
   «لسه بنتحقق، تنشر على أي حال؟» dialog or it stays a DRAFT. Check the Shorts list says علني.
6. `check` → verifies the latest IG media and FB reels.
7. Stop the office and tunnel you started.
8. The tool can't post comments (missing scopes): the owner posts the first comment (links/sources) by hand — tell him the text.

## English version of a reel already posted in Arabic
FB normal reel + IG trial only.

## Record
`WS/publishing/<YYYY-MM-DD>-<slug>.md`: approval quote, video facts (length, LUFS, still seconds),
cover, every platform id/URL, what the owner must finish by hand. Then a project memory note for the short.
