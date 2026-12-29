# Redesign

Contents: Audit, Directions, The board, Porting, Keeping it.

A redesign may change everything about how the app is organised and looks. It
keeps what the app does and what people have saved: layouts they arranged,
settings, accounts and links.

## Audit

1. Capture every main screen of the running app onto one page. Seen together,
   the inconsistencies are obvious.
2. List the things the app is about (accounts, hosts, orders) and count how
   many ways each is drawn.
3. List the main jobs and count the taps for each. Mark where people wait,
   guess or go back.
4. Sort what exists: **keep** (it works or gives the app its identity),
   **fix**, **merge**, **remove**. An existing look is evidence, not a rule,
   and neither is a designer's file: say which parts hold up and which do not.
5. Ask only what the captures and the code cannot answer, three questions at
   most, each with a recommended answer.

## Directions

Draw three directions for the most important screen before going wide. They
must differ in **structure**: what comes first, how things are grouped, how
you move. Three palettes on one layout is one direction.

For each, give a name, the idea in one sentence, what it makes easier and what
it costs. Recommend one. The user chooses, or combines, before the rest is
drawn. If the user already chose a direction, skip this and use it.

## The board

One self-contained HTML file, kept outside the app's source unless the project
has a place for it. It holds everything the user must judge:

- **Now and proposed**, side by side, at the same size and with the same data.
- **Main screens** at true size: 360 and 390 wide for phones, 1440 for
  desktop, and the wide layout if there is one.
- **The hard states**: empty, loading, error, offline, longest content,
  keyboard open.
- **Components**: buttons, inputs, rows, cards and bars, in every state.
- **Icons**: each at real size and enlarged, with name, meaning and where it
  is used.
- **Tokens**: colours with contrast figures, type sizes, spacing, radius.

Load the app's own fonts, icon files and token values. Draw each screen in a
fixed-size frame, so one capture shows them all. Any Chromium-based browser
works:

```bash
chromium --headless --hide-scrollbars --window-size=1800,2400 \
  --screenshot=board.png board.html
```

Look at the capture before showing it. Text spilling out of a frame, a missing
glyph or a wrong font makes the comparison worthless. Fix the board, capture
again, then ask for a verdict by section. Apply the answer to the board, not
only to the conversation.

## Porting

1. Tokens and shared components first, then one complete flow end to end.
   Compare it with the board on a device before touching the next.
2. Move screen by screen. Finish and delete the old version of each, so two
   designs do not live side by side.
3. Compare each screen with the board at the same size and list the
   differences. Fix them, or change the board and say why.
4. Check that saved layouts, settings and deep links survive.

## Keeping it

Write the decisions where the project keeps its rules. With no such place,
offer a short `DESIGN.md` at the root:

```markdown
# Design
For: who uses it, when, and for what
Identity: what makes it recognisable without the logo
Objects: each main thing, its icon, name and order of fields
Tokens: where colours, type, spacing and radius live in the code
Icons: where the index is, the grid and stroke, how to add one
Structure: the navigation, and what the user can rearrange
Rules: decisions with their reasons, including rejected ideas
References: apps to learn from, and what to take from each
```

Point at token files instead of copying their values. Rejected ideas are worth
writing down: they stop the next redesign from proposing them again.
