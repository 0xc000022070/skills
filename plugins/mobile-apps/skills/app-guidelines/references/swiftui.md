# SwiftUI

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** `accessibilityLabel`, `accessibilityAddTraits`. Look
  for `onTapGesture` where a `Button` belongs.
- **Announce a change:** `AccessibilityNotification.Announcement` (iOS 17).
- **Text size blocked by:** `.font(.system(size:))`, `dynamicTypeSize`, a fixed
  `frame(height:)` around text.
- **Text cut or shrunk by:** `lineLimit`, `minimumScaleFactor`.
- **Reduced motion:** `accessibilityReduceMotion` in the environment.
- **Action above the keyboard:** `safeAreaInset(edge: .bottom)`, with a
  `spacing` so it does not touch the field. By itself the scroll stops at the
  text being typed: when focus changes, bring the label, field and hint into
  view together with `ScrollViewReader`.
- **Bar that stays:** `navigationTitle` and `toolbar` in a `NavigationStack`,
  which collapse a large title by themselves. Look for a hand-made back button
  or a title `Text` inside the `ScrollView`.
- **Keyboard key:** `submitLabel` with `onSubmit` and `@FocusState`. Number and
  phone pads have no return key.
- **Autofill:** `textContentType`.
- **Kept after the app is killed:** `@SceneStorage`, for the open screen and
  each typed field, never a password.
- **Guard a swipe down:** `interactiveDismissDisabled`.
