# Behaviour

Contents: Feedback, Loading, Errors, Page or modal, Forms and keyboard,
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
- System back closes the top layer first and never loses typed data.

## Forms and keyboard

- Design the screen with the keyboard open; that is how it is used. The
  focused field and the way forward both stay visible.
- When the next step is not typing, dismiss the keyboard.
- Buttons do not jump when the keyboard or its toolbar appears.
- Use the right keyboard type, autofill and return key action.
- A visible label stays after typing starts. A placeholder is not a label.
- Validate when leaving a field, not on every key.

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
