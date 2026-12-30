---
name: app-taste
description: Designs, redesigns and critiques app interfaces - iOS, Android, desktop and web apps with logged-in screens. Use when an app screen looks generic, inconsistent, cramped or confusing, or for a new screen, flow, icon set or full redesign. Not for marketing or landing pages.
allowed-tools: Read Grep Glob Edit Write
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "2.0.0"
  category: design
---

# App Taste

The target is an app that someone opens twenty times a day and never has to
study: Linear, Tailscale, X, Rex, Things. Dense but calm, ordinary parts placed
exactly, and every mark on the screen doing a job. If someone notices the
design before the content, it is too loud.

The user's words win over this file, then the project's own design rules.

## Before drawing

Write down, in one line each:

- the question the person opens this screen with, and the row or number that
  answers it;
- the one thing that needs them now, if there is one;
- the things on the screen, and what tells each from its neighbour in half a
  second.

## Its own face

The layout is ordinary; the character comes from five decisions made once,
each with a reason from this product, and kept on every screen:

- **ground**: light or dark, by where and when it is used. White, near-black or
  a neutral with a trace of tint; never a pastel or a saturated field;
- **accent**: a colour this product can own, spent on a few small places;
- **type**: one family with a voice that suits it, two weights;
- **shape**: square, soft or round, for marks, buttons and fields alike;
- **grouping**: open rows with hairlines, rows with only air between them, one
  surface per group, a timeline, columns. Take the one that shows how these
  things relate. Open rows come before cards.

White cards on pale grey with a blue button is what comes out when nobody
decided. Two products side by side should not pass for the same app. Character
never comes from decoration: no blobs, patterns, mascots or props taking room.

If the product has a central fact with a form of its own (a route has stops, a
week has days), show it small, inside a row or the header, where it says more
than the words would.

## Space follows work

- Give an element the height its job deserves. A title, a brand, a date, a
  total nobody acts on: one line. The list people came for: the rest.
- A usual row is 52 to 64 points: a mark, a one-line title, one quiet line of
  detail, one value or state at the right edge. Six to nine things should be
  readable without scrolling when there are that many.
- Rank with shade and weight before size: titles in full-strength text, details
  in grey, old or finished things in a fainter grey. At most one size jump, for
  a figure that is the reason to open the app, and no more than twice the size
  of a row title.
- Empty space separates groups. Space left over inside a card or a header is
  waste. Parts stay together from the top; spare space goes below them, never
  as a hole in the middle.

## Told apart at a glance

- Each thing gets its own mark: its real logo if it has one, a photo or face
  if it is a person, otherwise a simple solid glyph in its own colour,
  on a small tile only where the row is about a thing with an identity. 20 to
  32 points, one shape everywhere.
- A mark must be understood without its label. Draw it at the size it is used,
  look at it, and swap it for a plainer one if you hesitate. No thin default
  outline icon standing for a specific thing.
- Icons on things and on actions, not on every line of text.
- A larger drawing earns its place only if the person reads something from it:
  which piece is missing, how full, how far. Otherwise leave it out.

## Words

- Titles fit on one line. Shorten the words before the type.
- Say each fact once. If the section says "Due today", the rows do not.
- Plain labels a person would say aloud. No slogans, no small capital
  letters above headings, no explaining what the screen is.
- Figures carry their unit or meaning beside them.

## Colour

- Colour covers a few per cent of the screen: marks, a state dot or word, the
  one filled button. No coloured panels, banners or headers.
- One accent for what can be pressed, and a small fixed set for state: red
  only for failed, overdue or destroying; amber for waiting on the person;
  green for done or running well.
- The normal state is quiet. Only the exception gets a coloured label.
- Separate surfaces by a slight step in background, not by outlines plus
  shadows plus fills.
- Skip what every generated screen has: cream paper with a serif headline,
  purple gradients, glowing edges, a coloured bar down the side of a card.

## Things where they belong

- Use the control people know for the job: a switch, a stepper, segments, a
  search field, a bottom sheet, chips to choose among few.
- One main action, near the thumb. Others live in the detail or behind a menu.
  Something destructive is visible as such and stands apart.
- State sits on the thing it describes, not in a banner about it. Something
  that needs an answer comes first, says in plain words what is asked, and
  carries its answer buttons right there. It wins by place, full-strength text
  and the only filled button on the screen, while the rest steps back.
- In a form, what is already filled is compact, and the step being done now is
  open and obviously next.

## Finish

Take a screenshot and look at it as a stranger would, then fix:

- text or an icon off centre in its button, tile or chip;
- edges that nearly line up, gaps that nearly match, radii that disagree;
- a line that wraps, a word cut short, a stray divider under a last row;
- a card stretched past its content, a hard edge where content meets a fixed
  bottom bar;
- anything you could cover with a thumb without losing information: remove it.

Then compare the screens with each other: same row, same header, same button.

## More, only when the task needs it

- Redesigning an existing app: [redesign.md](references/redesign.md).
- Loading, errors, long forms, page or modal:
  [behaviour.md](references/behaviour.md).
- Tablet, desktop, web or widgets: [platforms.md](references/platforms.md).
- Accessibility, keyboard, back, permissions, stores: the `app-guidelines`
  skill.
