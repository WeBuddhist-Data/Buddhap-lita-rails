# Task: paragraph the Buddhapalita commentary (དབུ་མ་རྩ་བའི་འགྲེལ་པ་བུདྡྷ་པཱ་ལི་ཏ) by core meaning — ONE chunk

Folder: C:/Users/LENOVO/Obside/Buddhap-lita-rails/0-INBOX/temp/SEG-bp/
Input: chunk_N.txt — "number<TAB>unit". A unit is a clause ending at a shad; numbers are consecutive. Read the WHOLE chunk, in slices (awk/sed), every unit. Do not edit it.
Root text, for recognising quoted root verses (reference only):
C:/Users/LENOVO/Obside/Fundamental-Verses-on-the-Middle-Way-rails/1-SOURCES/Text/  (the single .md there)

The user's wish: make paragraphs (དུམ་མཚམས་) at the boundary of EACH CORE MEANING (བརྗོད་དོན་སྙིང་པོ་རེ་རེ). This commentary has no sa bcad.
So you only decide which unit numbers BEGIN a new block. You never retype text.

Output: out_N.tsv — one line per block, ascending: "<first unit number>" or "<first unit number><TAB>v" for a verse block.
The first unit of your chunk must be listed. A block runs until the next listed number.

Rules
1. One block = one point. A new block at: a new topic; a new objection/question (ཅེ་ན།, འདིར་སྨྲས་པ།, ཁ་ཅིག་ན་རེ); its reply (བཤད་པ།, འོ་ན) — a short objection that ends "…ཅེ་ན།" is its own block and "བཤད་པ།" starts the reply block;
   an alternative explanation (ཡང་ན་); another party's view (གཞན་དག་); a new argument (a new "ཡང་…" refutation, a new item of an enumeration or of the refuted alternatives: from self / other / both / neither, each separately argued); the move from gloss to scriptural support.
2. Do NOT split sentences that elaborate, illustrate (དཔེར་ན) or argue for the same point — keep them together even if long. Never cut in the middle of a sentence: a block must not end on a unit that ends in ཞིང་། / ཅིང་། / སྟེ། / ཏེ། / ནས། / པས། / ལ། (mid-sentence) unless what follows is a quotation/verse it introduces.
   But do not produce huge blocks: a long argument that has clearly distinct steps gets one block per step. Aim: typically 1–6 sentences per block (roughly 30–200 syllables).
3. Every verse (metrical lines of equal syllable count: root stanzas and quoted scripture/verses) is its own block marked v: first pada starts it, and the unit after the last pada must start a new block. Do not merge two different quotations. A verse block holds only padas.
   The introducing phrase (…ལས། / …གསུངས་པ། / སྨྲས་པ།) stays in the block before the verse (on its own if it is a separate move). A closing "ཞེས་གསུངས་སོ།" after a verse starts the next block; if the commentary continues explaining from "ཞེས་…", that explanation belongs to that same block.
4. Chapter end colophon ("…ཞེས་བྱ་བ་སྟེ་རབ་ཏུ་བྱེད་པ་…པའོ།། །།") ends its block and is a block of its own; "བམ་པོ་…" markers and homage lines are blocks of their own.
5. Verify: numbers strictly ascending, all inside your chunk. No python exists on this machine; use awk/perl if needed.
Report only (very short): number of blocks, and up to 5 doubtful places (unit number + why).
