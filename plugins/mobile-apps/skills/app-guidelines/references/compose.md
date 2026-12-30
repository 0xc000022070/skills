# Jetpack Compose

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** `contentDescription`, `Modifier.semantics`,
  `stateDescription`. Look for `clickable` without a `role`.
- **Announce a change:** `liveRegion` in semantics.
- **Text size blocked by:** text sized in `dp`, a fixed `height` around text.
- **Text cut or shrunk by:** `maxLines`, `TextOverflow`, `autoSize`.
- **Reduced motion:** the system animator scale.
- **Action above the keyboard:** `imePadding()` on the bar, in an edge-to-edge
  activity.
- **Bar that stays:** `TopAppBar` in the `topBar` of a `Scaffold`, with
  `pinnedScrollBehavior()` for a form. Look for a back button or a title inside
  the `verticalScroll` column.
- **Keyboard key:** `ImeAction.Next` and `Done` with `KeyboardActions`.
- **Autofill:** `contentType` in semantics, such as `ContentType.NewPassword`.
- **Kept after the process is killed:** `rememberSaveable` or
  `SavedStateHandle`. Plain `remember` is lost on rotation too.
- **Guard back:** `BackHandler` or `PredictiveBackHandler`.
