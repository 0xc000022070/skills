# Craft

Contents: Hierarchy and density, Consistency, Icons, Colour, Type, Motion,
Words, Too much text in one place, Defaults to refuse.

## Hierarchy and density

- The first look is the largest or strongest thing on the screen. If three
  things compete, two are wrong.
- Give each element the space its job needs. A one-tap shortcut does not take
  a third of the screen, and a dense tool does not hide half its data behind
  padding.
- Too plain also fails. When every row, tab or section looks the same, people
  must read to navigate. Give each kind its own icon, shape or position so it
  is recognised before it is read.
- Group with space and alignment first, then a line, then a container. A card
  is one distinct object, and cards do not nest.
- Space between groups is larger than space inside them. Check the seams:
  between a banner and the tabs under it, a form and its buttons, a list and
  the bar over it. That is where layouts get cramped or cut off.
- Scrolling content passes under a fixed bar with a deliberate edge (fade,
  line or material), never a hard cut.

## Consistency

- The same object looks the same everywhere: same icon, name, order of fields
  and status colours in the list, the detail, the widget and the notification.
- One primary button style, one card, one input, one radius scale, one icon
  family. Before adding a variant, find the one that exists.
- When a fix lands on a shared component, look at every screen that uses it.
  A change that helps one screen often breaks another.
- Cards of one kind keep one size and one skeleton. Missing data leaves its
  place or a short note, so the row does not jump.

## Icons

Icons carry an app's identity, and they are judged harder than anything else.

- **One meaning each.** Look in the project's icon index first. Never borrow a
  glyph that already means something else, and never use two glyphs for one
  action on different screens.
- **Recognisable without its label** at the size it ships. Test at that size,
  not enlarged. A diamond, a spark or an abstract blob says nothing.
- **Drawn as one family:** same grid, stroke, corner and optical weight. A
  stock icon among custom ones shows immediately.
- **Sized to its role.** An icon supports its row or button; it does not
  dominate it. Centre it by eye.
- **Real brands use their real mark**, from the brand's own source and in line
  with its terms. Never redraw a logo from memory.
- For a new icon, show two or three options at real size beside its
  neighbours, each with its name, its meaning and where it is used.

## Colour

- One accent, for action and selection. Status colours mean status and
  nothing else.
- Check what a colour says in context. Red on something still running reads as
  failed.
- Red and green in a diff, or yellow for a warning, are conventions people
  rely on. Tune the shade to the palette and keep the meaning.
- Text on a coloured surface uses the colour made for that surface, checked in
  every variant. Accent text on a warning button is the usual miss.
- Build each theme as its own set of values. A theme that only swaps the
  accent looks unfinished.

## Type

- Few sizes with clear steps, each with a job. No near-duplicates.
- Numbers that change or line up use tabular figures.
- Uppercase and monospace belong to an identity that chose them, not to
  every small label.
- One stray font or weight on one screen reads as a bug. Check the screens
  nobody opens: login, terms, errors, updates.

## Motion

- Motion explains a change: where something came from, that it was received,
  that it is working. Nothing else moves.
- Things that open also close with motion. Both directions, one character.
- Common actions are instant or close to it. Save the memorable moment for
  something rare.
- Animate only what stays smooth on a slow phone, and stop what is off screen.

## Words

- Say the thing in the user's language: "Host is off", not "Unreachable".
- A button names its result: "Delete 3 photos", not "Confirm".
- The words on the screen match the title that led to it. A delete button does
  not belong inside "Edit".
- Remove text the screen already shows.
- Never show invented numbers, people, reviews or logos as if they were real.

## Too much text in one place

Text that does not fit is a sign that one spot has too many jobs. Decide what
the spot is for before touching its size.

- **A button carries one verb and its object**, up to about three words. The
  price, the count, the condition or the warning goes in a line beside it, not
  inside it: "Pay" under a large total, not "Pay 1,240.00 to Ana with Visa".
- **A row answers one question**: which one is this? Name first, then the one
  or two facts people compare. The rest is on the detail.
- **A title names, a line under it explains.** Do not make one do both.
- **Several labels fighting for a line** means too many choices at one level.
  Merge, group or move the rare ones before shrinking any.
- **A value and its label** may not both be needed. "Expires in 3 days" needs
  no "Expiry date:" before it.
- Write the real words early, in the longest language. A layout drawn around
  "Title" breaks on the first real one.

## Defaults to refuse

Each of these appears when no decision was made. Keep one only with a reason
specific to this app.

- A greeting above a grid of equal stat cards.
- Everything in rounded cards with the same soft shadow.
- Purple to blue gradients, glows, glass on ordinary surfaces.
- The default icon library at its default stroke, or emoji as icons.
- A pill or badge on every row.
- A sheet or modal for every task.
- A large empty state illustration with a cheerful sentence.
- Uppercase letterspaced labels above every heading.
- A copy of the category leader's look with the colours changed.

Final test: cover the logo and the accent. If this could be any app in the
category, the structure, type or icons still need a decision.
