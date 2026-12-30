# Flutter

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** `Semantics`, `semanticLabel`. Look for a bare
  `GestureDetector`.
- **Announce a change:** `Semantics(liveRegion: true)`.
- **Text size blocked by:** `TextScaler.noScaling`, a fixed `height` around text.
- **Text cut or shrunk by:** `maxLines`, `TextOverflow`, `FittedBox`.
- **Reduced motion:** `MediaQuery.disableAnimationsOf`.
- **Action above the keyboard:** `resizeToAvoidBottomInset`, or pad by
  `viewInsets.bottom`.
- **Bar that stays:** `Scaffold.appBar`, or `SliverAppBar` with `pinned: true`.
  Look for a back button or a title inside the scroll view.
- **Keyboard key:** `textInputAction` with `onSubmitted`.
- **Autofill:** `autofillHints` inside an `AutofillGroup`.
- **Kept after the process is killed:** `RestorationMixin`. It does nothing
  without `restorationScopeId` on the app and a route opened with
  `restorablePush`; iOS also needs a restoration ID in the storyboard. The
  route builder is a top-level function with `@pragma('vm:entry-point')`. As a
  static method of an unmarked class, the app reopens blank.
- **Guard back:** `PopScope`.
