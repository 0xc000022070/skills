# Android Views (XML)

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** `android:contentDescription`, `labelFor`,
  `stateDescription`. Look for click listeners on plain layouts.
- **Announce a change:** `accessibilityLiveRegion`.
- **Text size blocked by:** `textSize` in `dp`, a fixed `layout_height` around
  text.
- **Text cut or shrunk by:** `maxLines`, `singleLine`, `ellipsize`,
  `autoSizeTextType`.
- **Reduced motion:** the system animator scale.
- **Action above the keyboard:** pad by `WindowInsetsCompat.Type.ime()`.
- **Bar that stays:** a `MaterialToolbar` outside the `NestedScrollView`, padded
  by the status bar inset. Look for a back button or a title inside the scroll
  view.
- **Keyboard key:** `imeOptions` with `actionNext` and `actionDone`.
- **Autofill:** `android:autofillHints`.
- **Kept after the process is killed:** `onSaveInstanceState` or
  `SavedStateHandle`. A view keeps its own state only if it has an id.
- **Guard back:** `OnBackPressedCallback`.
