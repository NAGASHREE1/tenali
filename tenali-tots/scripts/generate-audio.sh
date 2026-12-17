#!/usr/bin/env bash
# Regenerates the spoken clips used by Tenali Tots (macOS only: uses `say` + `afconvert`,
# then trims trailing silence with the bundled Python helper).
set -euo pipefail
cd "$(dirname "$0")/.."

OUT="assets/audio"
mkdir -p "$OUT"
rm -f "$OUT"/*.wav

VOICE="${VOICE:-Samantha}"
if ! say -v '?' | grep -q "^${VOICE} "; then
  VOICE=""
fi
voice_args=()
if [[ -n "$VOICE" ]]; then
  voice_args=(-v "$VOICE")
fi

make_clip() {
  local name="$1" rate="$2" text="$3"
  local tmp
  tmp="$(mktemp -t beatbuddy)"
  say "${voice_args[@]}" -r "$rate" -o "$tmp" "$text"
  rm -f "$OUT/$name.wav"
  afconvert -f WAVE -d LEI16@22050 "$tmp" "$OUT/$name.wav"
  rm -f "$tmp"
  python3 scripts/trim_silence.py "$OUT/$name.wav"
}

# Counting words (one per beat in Stages 2 and 3)
words=(one two three four five)
cap_words=(One Two Three Four Five)
for i in 1 2 3 4 5; do
  make_clip "number-$i" 140 "${words[$((i-1))]}"
  make_clip "praise-$i" 150 "Yes! ${cap_words[$((i-1))]}!"
done

# Extra counting words for over-tapping while answering Stage 2 (six..ten)
more_words=(six seven eight nine ten)
for i in 6 7 8 9 10; do
  make_clip "number-$i" 140 "${more_words[$((i-6))]}"
done

# Stage feedback
make_clip "praise-yay" 150 "Shabaash!"
make_clip "try-again" 155 "Almost! Listen again."
make_clip "tap-first" 155 "Tap the drum first."
make_clip "done" 150 "Shabaash! Great listening!"

# Birthday party sharing game
make_clip "party-give-hat" 150 "Give one party hat to each friend."
make_clip "party-give-laddoo" 150 "Now give one laddoo to each friend."
make_clip "party-give-gift" 150 "Now give one return gift to each friend."
make_clip "party-thanks" 155 "Thank you!"
make_clip "party-already" 155 "Oops! I already have one."
make_clip "party-everyone" 150 "Everyone has one! Great sharing!"
make_clip "party-done" 150 "Wonderful sharing! The utsav is ready!"

# Amma's Tokri get-and-count game
make_clip "get-mangoes" 150 "Get me two mangoes."
make_clip "get-marbles" 150 "Get me three marbles."
make_clip "get-laddoos" 150 "Get me four laddoos."
make_clip "get-diyas" 150 "Get me five diyas."
make_clip "get-look-mangoes" 155 "Oops! Look for mangoes."
make_clip "get-look-marbles" 155 "Oops! Look for marbles."
make_clip "get-look-laddoos" 155 "Oops! Look for laddoos."
make_clip "get-look-diyas" 155 "Oops! Look for diyas."
make_clip "get-few" 155 "Not quite enough! Let's try again."
make_clip "get-many" 155 "That's too many! Let's try again."
make_clip "get-done" 150 "Wonderful helping! Amma's tokri is full!"

# Aankh Micholi find-and-collect game (child says the counting aloud)
make_clip "aankh-laddoos" 150 "Bring me two laddoos."
make_clip "aankh-mangoes" 150 "Bring me four mangoes."
make_clip "aankh-marbles" 150 "Bring me six marbles."
make_clip "aankh-diyas" 150 "Bring me eight diyas."
make_clip "aankh-ten-laddoos" 150 "Bring me ten laddoos."
make_clip "aankh-return" 150 "Now give them to Amma, one by one. You say the numbers!"
make_clip "aankh-yay" 150 "Yes! You found them all! Great counting!"
make_clip "aankh-done" 150 "Shabaash! You found every one and gave them all!"

# Super Bazaar shop-and-count game (child says the counting aloud)
make_clip "bazaar-choc-3" 150 "Put three chocolates in the trolley."
make_clip "bazaar-toys-6" 150 "Put six toys in the trolley."
make_clip "bazaar-books-9" 150 "Put nine books in the trolley."
make_clip "bazaar-pencils-12" 150 "Put twelve pencils in the trolley."
make_clip "bazaar-choc-15" 150 "Put fifteen chocolates in the trolley."
make_clip "bazaar-look-chocolates" 155 "Oops! Look for chocolates."
make_clip "bazaar-look-toys" 155 "Oops! Look for toys."
make_clip "bazaar-look-books" 155 "Oops! Look for books."
make_clip "bazaar-look-pencils" 155 "Oops! Look for pencils."
make_clip "bazaar-how" 150 "Drag each thing into the trolley. You say the numbers aloud!"
make_clip "bazaar-yay" 150 "Yes! You found the right number! Great counting!"
make_clip "bazaar-done" 150 "Shabaash! You filled the trolley and counted every one!"

echo "Generated clips:"
ls -1 "$OUT"
