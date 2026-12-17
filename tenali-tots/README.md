# Tenali Tots — Numbers by Ear

A sound-first early-numeracy game for young children, built as a standalone companion to **Vicharanashala’s Tenali** (the open-source adaptive maths platform named after Tenali Raman — <https://github.com/vicharanashala/tenali>).

Chinnu (the little teal buddy) taps out a beat; the child listens, then taps the drum the same number of times and presses **Done**. Around that core sit four Indianised play activities: **Chinnu’s Birthday Utsav**, **Amma’s Tokri**, **Aankh Micholi**, and **Super Bazaar**.

> This is a shareable standalone prototype aligned with Tenali’s “Learn by Playing” approach. It is not yet wired into the main Tenali app.

## The three drum stages

| Stage | What the child hears and sees | What is deliberately left out |
| --- | --- | --- |
| **1 · Just listen** | Beat pattern only (1–3 beats per round) | No number words, no numerals, no counting aloud |
| **2 · Hear the word** | Every beat is paired with the next spoken count: beat → “one”, beat → “two”, beat → “three” (1–4 beats). While answering, every drum tap is counted aloud too: tap → “one”, tap → “two”… | No written numerals |
| **3 · See the numeral** | Every beat is paired with its spoken count, and its numeral pops up with it: 1 → 2 → 3 (1–5 beats). While answering, every drum tap speaks and shows the running count too: tap → “one” + 1, tap → “two” + 2… | — |

Each session is five short rounds. Numbers are balanced so every number in the stage's range appears at least once, and sessions do not repeat the same number back-to-back.

## Chinnu’s Birthday Utsav (sharing game)

A playful real-world mission for roughly ages 4–5. Friends **Chintu** (bunny), **Guddu** (bear), **Mishti** (cat), **Tinku** (frog) and **Puchku** (penguin) arrive for Chinnu’s birthday utsav.

- **Round 1 — Party hats:** 3 friends, one party hat each.
- **Round 2 — Laddoos:** 4 friends, one laddoo each.
- **Round 3 — Return gifts:** 5 friends, one return gift (potli) each.

How it plays:

- Tap a friend to give them one item. It flies from the tray to their plate, they say “Thank you!”, and a green check appears.
- Tap a friend who already has one and they gently say “Oops! I already have one.” — helping the child notice empty plates rather than giving twice.
- The first friend without an item gently pulses as a hint, and the tray of items bounces.
- When everyone has one, the game counts the friends aloud together — highlighting each friend in turn while the count badge shows 1, 2, 3… — then celebrates with confetti and Amma’s praise.
- The **speaker** button repeats Amma’s instruction; **Next** moves to the next utsav round. A completion screen says **“Utsav Ready!”** and offers “Play the birthday utsav again”.

No scores, timers, ads, or wrong-answer buzzers anywhere.

## Amma’s Tokri (get-and-count game)

The child listens to Amma, finds the right kind of object on the table, and picks exactly the number she asked for.

| Round | Amma asks | On the table (always 10 objects) |
| --- | --- | --- |
| 1 | “Get me two mangoes.” | 5 mangoes, 3 laddoos, 2 marbles |
| 2 | “Get me three marbles.” | 6 marbles, 2 mangoes, 2 laddoos |
| 3 | “Get me four laddoos.” | 6 laddoos, 2 mangoes, 2 marbles |
| 4 | “Get me five diyas.” | 7 diyas, 1 mango, 1 marble, 1 laddoo |

How it plays:

- Amma’s request is shown in a banner with her voice, plus a **target card** showing the number and the object (e.g., `3` + marble icon). The speaker button repeats the request.
- Tap an object on the table:
  - **Right kind:** it flies into the tokri, the tokri badge counts up (1, 2, 3…), and the next number is spoken aloud — so every pick is both told and shown. There are always extra target objects on the table, so the child has to stop at the right number rather than grab them all.
  - **Wrong kind:** the object wobbles with a gentle boop and Amma says “Oops! Look for mangoes.”, so the child learns to check the attribute before counting.
- **Done** lights up once at least one object is in the tokri. Pressing it checks the count:
  - **Exactly right:** “Yes! That’s two mangoes — great counting!”, confetti, sticker reward, and Next.
  - **Too few or too many:** a gentle explanation (“Not enough yet — we need three marbles.” / “Too many! We only need five diyas.”), then the tokri empties, the table resets, and Amma repeats the request.
- A completed round always earns a sticker; a round with no wrong-object taps and no failed Done attempts also earns a bonus **Chamak Sitara**. The 4-round activity ends with a **“Tokri Full!”** screen and a replay button.

## Aankh Micholi (find, collect and give)

The **Aankh Micholi** card — the Indian hide-and-seek game — is reimagined as a find, collect and give-count activity that grows from 2 up to 10. Chinnu walks around a garden to find what Amma asks for, brings it back, and gives each item to Amma while **the child says the numbers aloud**. The platform does not count out loud for them.

How it plays:

- **An animated garden track.** A looping trail winds past trees, clouds, butterflies and up to fifteen bobbing objects (fewer in the early rounds). Amma sits on her charpai waving; Chinnu stands nearby with a little tokri. Amma’s request is spoken and shown in the banner, with a target card (number + object icon) and a speaker button to repeat it.
- **Drag to walk — no grid of buttons.** Press or drag anywhere in the garden and Chinnu walks toward your finger or pointer (arrow keys also work). She only picks up an object when she arrives on it:
  - **Right object:** it pops into **My Tokri** with a chime and “Found a laddoo!” — no number is spoken.
  - **Wrong object:** it wobbles with a gentle “Oops! That’s a marble. We need laddoos.” (with audio) and stays in the garden.
  - Objects are visible, but spread around the trail, so the child must go around the garden to collect them.
- **Bring the tokri back to Amma.** When Chinnu reaches Amma with items, Amma stops calling and My Tokri unlocks. A voice says “Now give them to Amma, one by one. You say the numbers!” and the banner reminds the child: *“Give each item to Amma, one by one. You say the numbers aloud!”*
- **The child counts — the platform stays silent.** Tap each item in My Tokri and it flies to Amma’s tokri, gets a numbered badge (1, 2, 3…) and updates Amma’s visual count badge. **No counting number is spoken by the platform** during collecting or giving; the child says 1, 2, 3… aloud. (There is no microphone — this is intentional, not speech recognition.)
- **No Count button.** There is no “Count them!” button and no separate check button. As soon as My Tokri is empty, the game checks automatically:
  - **Exactly Amma’s number:** celebration, confetti, sticker reward, and Next; the banner confirms the exact count (“Yes! That’s ten laddoos — you found, gave and counted every one!”), while the audio cheer stays free of counting words.
  - **Too few or too many:** “You gave two, but Amma asked for three. Let’s try again!” (with audio), then both tokris empty, Chinnu walks back to the start, and Amma repeats the request.

| Round | Amma asks | Objects scattered around the garden |
| --- | --- | --- |
| 1 | two laddoos | 3 laddoos, 3 mangoes, 3 marbles |
| 2 | four mangoes | 6 mangoes, 2 laddoos, 2 marbles |
| 3 | six marbles | 8 marbles, 2 laddoos, 1 mango, 1 diya |
| 4 | eight diyas | 10 diyas, 1 mango, 1 marble, 1 laddoo |
| 5 | ten laddoos | 12 laddoos, 1 mango, 1 marble, 1 diya |

- Extra target objects are always present, so stopping at the right number — not grabbing everything — is part of the game.
- A completed round always earns a sticker; a round with no wrong-object touches and no count mismatches also earns a bonus **Chamak Sitara**. Finishing all five rounds shows **“Shabaash!”** and “Play Aankh Micholi again”.
- Everything is animated: Chinnu walks (legs and arms swing), blinks and carries a tokri; Amma waves, blinks, reaches out and cheers; trees sway, sun rays turn, clouds drift, butterflies flutter, the trail dashes move, and objects bob. Animations respect `prefers-reduced-motion`.
- The spoken prompts use the app’s English voice; all on-screen text is in English with Indianised names (Chinnu, Amma, Laddoo, Mango, Marble, Diya, Tokri, Chamak Sitara, Aankh Micholi).

## Super Bazaar (pack the trolley and count up to 15)

The **Super Bazaar** card is a shopping-and-packing counting game that grows from 3 up to 15. Amma asks the child to put a number of items in the trolley, and **the child says each count aloud** as the item lands — the platform stays silent on counting.

How it plays:

- **Four shelves, one trolley.** The store has chocolates, toys, books and pencils. Amma’s request is spoken and shown in the banner with a target card (number + item icon); the speaker button repeats it.
- **Drag or tap to pack.** Drag an item from its shelf into the trolley (a ghost follows the pointer and the trolley highlights), or simply tap it. Each packed item flies into the trolley, shows a numbered count badge and a tiny item icon; **no number is spoken by the platform**. Keyboard Enter/Space on a focused item also adds it.
- **Wrong item:** it wobbles with a gentle boop and Amma says “Oops! Look for chocolates.” The message clears on the next correct pickup, and no item is packed.
- **Checkout** lights up after the first item. There is no auto-check — the child decides when to press it:
  - **Exactly right:** celebration, confetti, sticker reward and Next; the banner confirms the exact count (“Yes! That’s fifteen chocolates — you found, counted and packed every one!”) with a non-counting cheer.
  - **Too few or too many:** a gentle explanation (“You have three toys, but Amma asked for six. Let’s try again!” / “Too many! You have thirteen pencils, but Amma asked for twelve. Let’s try again!”) with audio, then the trolley empties, the shelves reset and Amma repeats the request.

| Round | Amma asks | On the shelves |
| --- | --- | --- |
| 1 | three chocolates | 4 chocolates, 2 toys, 1 book, 1 pencil |
| 2 | six toys | 7 toys, 2 chocolates, 1 book, 1 pencil |
| 3 | nine books | 10 books, 1 chocolate, 1 toy, 1 pencil |
| 4 | twelve pencils | 13 pencils, 1 chocolate, 1 toy, 1 book |
| 5 | fifteen chocolates | 16 chocolates, 1 toy, 1 book |

- Extra target items are always on the shelves, so stopping at the right number — not packing everything — is part of the game.
- A completed round always earns a sticker; a round with no wrong-item taps and no Checkout mismatches also earns a bonus **Chamak Sitara**. Finishing all five rounds shows **“Shabaash!”** and “Play Super Bazaar again”.

## Rewards: Chinnu’s Sticker Book

A collection loop keeps the child coming back without adding pressure:

- **Every completed round — drum, utsav, tokri, Aankh Micholi, or Super Bazaar — earns one surprise sticker** (drawn from the 12 stickers still missing, so there are no duplicates). A round with a miss still earns a sticker; children are never left empty-handed.
- **Clean rounds earn a bonus Chamak Sitara:** finish a round with no misses (and, in the games with distractors, no wrong taps, failed Done attempts or count mismatches) to add a star on top. The reward pop shows the new sticker plus a “Bonus sitara!” badge.
- **After all 12 stickers are collected**, every completed round awards Chamak Sitaras instead (double for a clean round), so the collection never becomes pointless.
- **The sticker reveal** appears right in the celebration: the dimmed controls are replaced by a bright sticker card with a pop animation, and the sticker is added to the book on the menu.
- **Chinnu’s Sticker Book** sits on the menu with 12 tiles: collected stickers show their art and are tappable (a little wiggle + chime), while missing ones stay as dashed mystery tiles. Progress pills show `n / 12 stickers` and the star count.
- **Progress is saved in the browser** (`localStorage`, key `tenali-tots.rewards.v1`) so the sticker book survives page reloads and reopening the standalone HTML file. If storage is unavailable, rewards still work for the current session.

Sticker set: **Sooraj** (sun), **Sitara** (star), **Dhanush** (rainbow), **Gubbara** (balloon), **Topi** (party hat), **Laddoo**, **Tohfa** (return gift), **Dhol** (drum), **Rocket**, **Taj** (crown), **Titli** (butterfly), and **Chinnu**.

## Run it locally

```bash
npm start
```

Then open <http://localhost:4173>. Stop the server with `Ctrl+C` in that terminal, or `kill <PID>` (find it with `lsof -nP -iTCP:4173 -sTCP:LISTEN`).

To play on a tablet on the same Wi-Fi:

```bash
HOST=0.0.0.0 npm start
```

and open `http://<your-computer's-local-IP>:4173` on the tablet. If port 4173 is busy, use `PORT=4174 npm start`.

No install step or dependencies are needed; `server.mjs` is a tiny static file server.

## Send it to peers for review

**A `localhost` link only works on your own computer.** Peers cannot open it. Two easy options:

1. **Self-contained file (easiest):** run

   ```bash
   npm run build:review
   ```

   This creates `dist/tenali-tots.html` — CSS, JavaScript, and all voice clips are embedded in one file — and zips it as `dist/tenali-tots.zip`. Send either by email, WhatsApp, Slack, or Drive. Peers just double-click it in Chrome, Safari, Edge, or Firefox with sound on; no server or install needed.
2. **Deploy the folder:** upload this folder (or `dist/tenali-tots.html`) to any static host (Netlify Drop, Vercel, Cloudflare Pages, GitHub Pages) and share the public URL. A temporary tunnel such as `cloudflared` or `ngrok` also works but only while your computer is online.

A short message you can send with it:

> This is Tenali Tots, a sound-first early-numeracy game for ages 3–5, inspired by Vicharanashala’s Tenali. There are three drum stages (beats only → every beat and tap counted aloud → counting plus numerals), plus Chinnu’s Birthday Utsav (sharing), Amma’s Tokri (get-and-count), and Aankh Micholi (drag around the garden, find things, and give them to Amma while saying the numbers aloud), and Super Bazaar (pack the trolley with the right items and count up to 15 aloud). Open the attached HTML with sound on and try each card. I’d love feedback on pacing, clarity for a child, and whether the activities feel playful and easy to follow.

**When you send an updated build:** the localhost URL always serves the latest files on refresh, but reviewers only get the latest version of the standalone HTML if they replace their old copy. Re-send `dist/tenali-tots.html` or `dist/tenali-tots.zip`, ask them to replace the old file, and refresh/reopen it. Sticker-book progress is stored in the browser under the same key, so it is kept when the localhost page or the same standalone file is reloaded.

## How a drum round plays

1. The beat starts automatically when a round begins. The yellow **Listen** button replays it at any time.
2. **Stage 1:** only the repeated marimba beat plays. **Stages 2–3:** each beat is followed immediately by its spoken count word, and in Stage 3 its numeral pops up as well.
3. Chinnu tilts the drum toward the child. They tap it once per beat they heard. **In Stage 2 every tap is also counted aloud** — tap → “one”, tap → “two”, tap → “three”… **In Stage 3 every tap is counted aloud and shown**, with the numeral card counting up with the taps (it hides while answering and pops back in on the first tap; over-taps show 6, 7… up to the spoken clips at ten).
4. In Stage 3, the numeral card starts hidden while answering, then pops in on the first tap and counts up 1, 2, 3… with each tap (over-taps show the higher count). On a correct answer, the target numeral stays up beside Chinnu.
5. The green **Done** button lights up after the first tap. A correct answer gets a jingle, confetti, spoken praise, a **sticker reward pop**, and a **Next** button (it also advances on its own after a few seconds).
6. A miss is gentle: “Almost! Listen again.” The same round replays slower — in Stage 3, the numerals count up again from 1 as a scaffold. After any miss, manual replays are slow too.

## Design notes for grown-ups

- **Answering by tapping** keeps Stage 1 free of words and symbols: the child holds the sound pattern in mind and reproduces it. Prompt beats and the child's drum taps use the same tuned-drum voice (taps are just slightly louder), so matches are made by sound pattern, not by a different timbre.
- **Stage 2** adds one-to-one counting language: every prompt beat gets exactly one spoken number word in order, with no final recap word — and the child’s own drum taps are counted aloud too, so listening, tapping, and counting stay in step. **Stage 3** adds the matching numerals progressively so sound, word, and symbol stay synchronised, and repeats that pairing during the child’s taps: each tap says its number and the numeral card counts up with it, landing on the target when the answer matches.
- **Voice clips** (`assets/audio/*.wav`) are pre-generated with macOS `say` (voice: Samantha), with leading/trailing silence trimmed so counting words sit tightly on the beat. To regenerate them: `npm run generate:audio` (macOS only; requires `say`, `afconvert`, and `python3`).
- If a voice clip is missing, the app falls back to the browser's `speechSynthesis`.
- The single-file build embeds the voice clips as data URLs, so the full game works offline when opened directly. The build script only reads and base64-encodes files — it never plays audio. Audio in the standalone HTML starts only in the browser, after the user clicks a stage or activity card (browsers do not allow sound before a tap/click). If sound is heard while running a build, it is coming from an open game tab or another audio process, not from `npm run build:review`.

## Project files

- `index.html` — menu, drum play screen, utsav screen, tokri screen, Aankh Micholi screen, Super Bazaar screen, completion screen
- `styles.css` — responsive styling and animation
- `app.js` — game flow, sound engine (Web Audio), utsav sharing game, Amma’s Tokri, Aankh Micholi, Super Bazaar, sticker rewards, confetti, debug hook
- `server.mjs` — dependency-free local static server
- `assets/audio/` — spoken counts (1–10), praise, feedback, utsav, tokri, Aankh Micholi, and Super Bazaar voice clips (57 clips)
- `scripts/generate-audio.sh` — regenerates the spoken clips
- `scripts/trim_silence.py` — trims silence from generated clips
- `scripts/build-single.mjs` — creates `dist/tenali-tots.html`
- `dist/` — self-contained shareable build and zip

## Handy for testing

Append `?debug` to the URL and inspect `window.__tenaliTots.getState()` (or the legacy alias `window.__beatBuddy.getState()`) in the console to see the current round, target, state, activity progress, recent voice cues, rewards, and loaded audio buffers. `resetRewards()` clears the sticker book for repeat testing.
