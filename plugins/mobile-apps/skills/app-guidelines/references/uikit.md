# UIKit

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** `accessibilityLabel`, `accessibilityTraits`. Look for
  gesture recognizers on plain views.
- **Announce a change:** `UIAccessibility.post` with `.announcement`.
- **Text size blocked by:** fonts without `preferredFont` and
  `adjustsFontForContentSizeCategory`, a fixed height constraint around text.
- **Text cut or shrunk by:** `numberOfLines`, `lineBreakMode`,
  `adjustsFontSizeToFitWidth`.
- **Reduced motion:** `UIAccessibility.isReduceMotionEnabled`.
- **Action above the keyboard:** constrain it to `keyboardLayoutGuide`.
- **Keyboard key:** `returnKeyType` with `textFieldShouldReturn`. Number and
  phone pads have no return key.
- **Autofill:** `textContentType`.
- **Kept after the app is killed:** `stateRestorationActivity(for:)` in
  the scene delegate, read back when the scene connects.
- **Guard a swipe down:** `isModalInPresentation`.
