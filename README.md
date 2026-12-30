# Bocario — Player Record

The player-facing campaign record for a home D&D game set in the city-state of Bocario.

**Live page:** https://xikub.github.io/Bocario-Player-Record/

It lists what the player characters know: the party, the people they have met, the factions, the places, the open questions, and a short session log. It is updated after each session.

---

## ⚠️ This repository is public — player-facing content only

Nothing goes in here except `index.html` and these support files.

The campaign's working files — prep sheets, NPC records, stat blocks, and the DM-only half of the knowledge ledger — live in a **separate, private** repository and must stay there.

Content for this page is generated from a single source of truth, `Story/Player Knowledge.md` in the private vault, which tracks what has actually been revealed at the table rather than what has merely been prepared.

---

## Updating

1. Have the page regenerated into `index.html`.
2. Run `publish.bat`.

The URL never changes, so players keep the same link.

## Technical notes

`index.html` is entirely self-contained — all CSS and JavaScript inline, no external fonts, images or scripts. It works offline and can simply be sent as a file if preferred. It uses `localStorage` only to remember the reader's search filter.
