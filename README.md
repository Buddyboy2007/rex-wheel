# REX Match Picker

Picks the next match of the Super Smash REX server tournament, with a menu-style animation:
the cursor runs through the rounds, rolls down the match list, and then both players' hands
pick their fighters on a character-select screen. The reveal card shows each fighter's tier and
place on the REX tier list, who the winner meets next, and how the two players are doing in the bracket.

**Open it:** https://buddyboy2007.github.io/rex-wheel/ and click anywhere.

## How picks work

- Only matches that are ready (both players known) and not yet decided can come up.
- A match that was picked counts as played and leaves the pool, so you can't get it twice.
- On GitHub Pages, picks are saved in your browser. **Reset picks** clears them.
- On the stream PC the page is served by the tournament server at `http://127.0.0.1:8779/wheel/`.
  Picks are shared there, and switching OBS to the **REX Wheel** scene picks a new match (at most once every 20 seconds).

## Options

Add any of these to the address:

| Option     | What it does                                        |
|------------|-----------------------------------------------------|
| `?mute`    | No sound                                            |
| `?obs`     | Hides the buttons (automatic inside OBS)            |
| `?offline` | Uses the bundled bracket even on the stream PC      |

All artwork on the menu and character-select screens is drawn by the page itself.
Fighter portraits come from the Smash Bros Comp site.
