---
name: app-taste
description: Designs, redesigns and critiques app interfaces - iOS, Android, desktop and web apps with logged-in screens - from the running app and real reference apps, on a visual board before code. Use when an app screen looks generic, inconsistent, cramped or confusing, or for a new screen, flow, icon set or full redesign. Not for marketing or landing pages.
allowed-tools: Read Grep Glob Edit Write
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.1.0"
  category: design
---

# App Taste

An app is used every day by someone in the middle of something. Good taste
here means they find what they came for at a glance, the same thing looks and
works the same everywhere, and the app could not be mistaken for another one.

The user's words win over this skill, then the project's own design rules
(`DESIGN.md`, a spec, a design-system skill), then what follows.

This skill covers choices with many good answers. Rules that pass or fail
(accessibility, cut-off text, the keyboard, back, permissions, stores) live in
the `app-guidelines` skill. Load it too before building or reviewing a screen,
and raise a conflict with it instead of silently breaking it.

## 1. Look before drawing

Do this even for a small change. Most rejected designs come from skipping it.

- **Run the app and capture the screen**, plus the screens before and after it
  and one that is considered good. Use the project's device tool or a browser.
  With no way to run it, ask for screenshots, or say the design is based on
  code alone.
- **Learn what each thing on the screen is.** A panel may be a widget the user
  arranges, a component shared by ten screens, or a plugin. Redrawing it as
  fixed page furniture gets the whole design wrong.
- **Read the rules and the history**: design docs, tokens, the icon index, and
  `git log` for the screen. Name any earlier decision the design reverses.
- **List the real data**: the fields that exist, and the shortest, usual and
  longest values. Design with those, never with invented figures.

## 2. Pick the size of the work

| Request | Do |
| --- | --- |
| One thing looks wrong | Fix it at its shared source, then check every screen that uses it. No board |
| A new screen or flow | Steps 3 to 6 for that screen, inside the existing system |
| "Redesign", "it sucks", "better than this" | [redesign.md](references/redesign.md). Moving the same panels around is not a redesign |
| Review or critique | Step 1, then the report in step 6. Change nothing |

Do not grow a fix into a redesign, and do not answer a redesign with a fix.

## 3. Decide what the screen is for

Write four lines before any layout:

- **Job:** what the person came to do, in their words.
- **First look:** the one thing they must see within a second.
- **Main action:** one, and where the thumb or pointer finds it.
- **Leaves out:** what moves deeper or goes away.

If the first look and the main action are not obvious in the current screen,
that is the problem to fix. Colour and radius will not fix it.

## 4. Set the bar with real apps

Find two or three apps that do this same job well and look at their actual
screenshots. For each, name one thing to take (structure, density, a way of
switching) and one thing that would be wrong here. Take ideas, never assets.
Say so when a reference was read about and not seen.

## 5. Design

Read [craft.md](references/craft.md) for anything visual,
[behaviour.md](references/behaviour.md) for states, form structure, modals,
errors and feedback, and [platforms.md](references/platforms.md) for the target platform.

Show it before building it whenever the layout, navigation or visual language
changes: a board as described in [redesign.md](references/redesign.md), with
the project's real fonts, tokens, icons and data. Prose is not a design the
user can judge.

Then build with the project's components. A new component needs a reason the
existing ones cannot cover.

## 6. Prove it and report

Capture the result where it runs, in the states `app-guidelines` lists:
smallest size, large text, longest content, keyboard open, each theme. Look at
every capture and fix what is wrong before showing it.

Report, in this order:

1. Before and after, side by side, same screen and same data.
2. What changed and why, one line each, in plain words.
3. Which earlier decisions it reverses.
4. What was not checked.

A critique uses the same evidence: each finding has a capture, what it costs
the user, and a concrete proposal. Order them by cost to the user. A finding
with no proposal is not finished.
