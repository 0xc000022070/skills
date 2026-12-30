---
name: app-guidelines
description: Checks an app against rules that pass or fail - accessibility, cut-off text, forms with the keyboard open, permissions, back and lost data, and App Store and Google Play requirements. Use when building or changing an app screen or form, auditing accessibility, or preparing a store release or listing. Not for visual style, which is app-taste.
allowed-tools: Read Grep Glob Edit Write
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.1.0"
  category: design
---

# App Guidelines

Every rule here can be checked with a yes or a no. How a screen should look,
what comes first and what gives the app its character belong to the
`app-taste` skill. When a design breaks a rule here, change the design; when
two designs both pass, taste decides.

## 1. Pick what applies

| The work touches | Read |
| --- | --- |
| Any screen or control | [accessibility.md](references/accessibility.md) |
| Text, buttons, fields, a form, anything typed | [text-and-forms.md](references/text-and-forms.md) |
| Back, permissions, notifications, saved state, screen sizes | [system.md](references/system.md) |
| A store release or listing, payments, tracking, user or AI content, deleting an account | [stores.md](references/stores.md) |

Then read the one file for what the screen is built with, which names the APIs
behind these rules: [compose.md](references/compose.md),
[android-views.md](references/android-views.md),
[swiftui.md](references/swiftui.md), [uikit.md](references/uikit.md),
[flutter.md](references/flutter.md),
[react-native.md](references/react-native.md) or [web.md](references/web.md).
Leave the others closed.

For a small change, check the screen it touches. For an audit or a release,
read all four topics and go through the app's main tasks: first launch, sign
in, the main job, purchase, settings.

## 2. Check on the running app

Code shows a label exists; only the app shows that it helps. Capture each
screen in the states that break things:

1. The largest system text size, on the smallest supported screen.
2. The keyboard open, on the first field and on the last one. Look at the top
   of the capture as well as the bottom: back and the title are whole.
3. The longest real content, and the longest supported language.
4. Each theme, with contrast measured.
5. The screen reader on, going through one main task from start to end.
6. Offline, and with each permission denied.

Use the project's device tool. Automated scanners find missing labels, small
targets and low contrast, and miss whether a label makes sense. With no way to
run the app, report those rules as not checked instead of passed.

## 3. Fix at the source

A failure usually lives in a shared button, input, row or sheet. Search for
the pattern across the app, fix the shared component, then check the screens
that use it. If a shared fix is too large for the task, say how many places
have the problem.

## 4. Report

List failures first, by what they stop a person from doing:

- **Blocks:** someone cannot finish a task, data is lost, or a store can
  reject the app.
- **Hurts:** the task can be finished with effort or confusion.

Each one names the screen, the rule, the evidence and the fix. End with what
was not checked. Do not list what passed unless asked.
