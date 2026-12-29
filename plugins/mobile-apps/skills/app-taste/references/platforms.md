# Platforms

Check version-specific claims in the official guidance before relying on them:
[Apple HIG](https://developer.apple.com/design/human-interface-guidelines/),
[Material 3](https://m3.material.io/),
[Android design](https://developer.android.com/design/ui).

An app may have a strong look of its own and still follow the platform for
navigation, back, text input, selection, sharing and permissions. Those are
habits, not style.

## iOS

- Tab bar for the top sections, push for depth, sheets for short tasks. The
  edge swipe back always works.
- Use one tab bar. A custom one with the native background still behind it is
  a common defect.
- Respect safe areas and Dynamic Type. Test on the smallest supported phone
  and the largest.

## Android

- System back, including the predictive gesture, closes the keyboard, then the
  top layer, then goes up.
- Draw edge to edge and handle the insets for the status bar, the navigation
  bar in both gesture and button modes, and the keyboard.
- Provide adaptive and monochrome app icons, and check them on a real launcher.
- Design for a mid-range phone. Smoothness there is part of the look.

## Tablets, foldables and resized windows

Change the structure when there is room: list and detail side by side,
navigation on the side. Stretching the phone layout wastes the space. Folding
or resizing keeps the person's place and their typed text.

## Desktop and web apps

- Pointer and keyboard are primary: visible focus, hover that reveals but never
  hides something essential, shortcuts for repeated actions, and a real target
  behind every link.
- Use the width for a second pane or more columns, not longer lines or larger
  cards. Dense is fine when the alignment is exact.
- Navigation shows where you are and lets sections be told apart at a glance.
  When there are many, show those that matter to this person and tuck the rest
  away.
- The narrow layout is designed too: tables become rows with the same priority
  of fields, and side navigation becomes a drawer or tabs.
- Back, refresh and a shared link land on the same view.

## Home screen widgets and small surfaces

Each size is its own design: small answers one question, wide adds context,
tall adds a list. Fill the shape, name the source when several look alike, and
make a tap land on exactly what was shown.
