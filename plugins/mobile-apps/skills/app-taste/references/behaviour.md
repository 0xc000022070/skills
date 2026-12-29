# Behaviour

Contents: Feedback, Loading, Errors, Page or modal, Shape of a form,
Placement of actions, Long work, Empty and extreme content.

## Feedback

- Every tap answers within about 100ms, even when the result takes longer.
- A control that opens something slow locks after the first tap, so repeated
  taps do not stack copies.
- A control that looks pressable is pressable, and one that does nothing does
  not look like a control. A button that is only bare text needs another cue:
  position, colour or shape.
- Confirm only what the screen does not already show.

## Loading

- A skeleton matches the real layout: same rows, heights and positions, so
  nothing shifts when data arrives. A loose "Loading..." line is not a state.
- Keep showing the last known data while refreshing, and mark it as old when
  that matters.
- Work that takes a while says what it is doing. If it can look frozen, show
  progress, the current step or elapsed time.

## Errors

- Different causes get different messages. "Phone is offline", "host is off"
  and "key was rejected" need different actions, so one generic message is a
  design bug.
- Say what failed, why if known, and offer the action that fixes it.
- Put the error beside what failed. Keep everything the person typed.

## Page or modal

| Use | For |
| --- | --- |
| Inline | A change to something already visible |
| Page | A task with steps, a form, or anything worth returning to |
| Sheet | A short choice that needs the screen behind it for context |
| Dialog | Confirming something that cannot be undone |

- Do not turn a page into a modal to save work. Moving an existing page needs
  a reason the user would agree with.
- No step in between when there is one sensible next thing: "Attach" opens the
  picker, not a menu that opens the picker.
- When a flow has steps, earlier choices stay visible and editable.

## Shape of a form

Decide how the questions are spread before drawing fields. First drop every
field that can be guessed, read from the phone, or asked later.

| Shape | Good for |
| --- | --- |
| One question per screen | A first time or rare task: sign up, a request, a setup. Questions that need thought, or whose answer changes what comes next |
| A few related fields together | Things known as one: name and surname, an address, a card |
| All on one page | Short forms, forms people repeat every day, and editing something that exists |

With one question per screen:

- The question is the title, in plain words, with the field already focused
  and the keyboard up. The main button stays right above it.
- A choice moves on with one tap. Typing moves on with the button or the
  keyboard's own key.
- Going back is easy and keeps every answer. How much is left is visible.
- A last screen shows all the answers, each editable without redoing the rest.
- Do not page a form someone fills in many times a day. It gets slower.

With several fields on a page, the main button still stays in view while
typing, and the hardest question does not come first. When the next step is
not typing, dismiss the keyboard.

## Placement of actions

- Actions on one item live with that item's detail. Put them on the list row
  only when people act on many rows in a session.
- Destructive actions sit apart from the main path. Prefer undo to a
  confirmation; confirm when undo is impossible, naming what is lost.
- Frequent actions go where the hand is. Rare and diagnostic ones go in a menu,
  including information only a developer would read.
- Two controls for one result means one goes.

## Long work

Uploads, builds and syncs do not hold the person on one screen. Show progress
inside the app wherever they go, and in the system notification when the
platform offers it. Say how it ended, with a way to retry.

## Empty and extreme content

Check zero, one, and hundreds of items; a very long name; a missing image; a
large amount; the longest supported language. An empty screen says what will
appear there and offers the action that fills it.
