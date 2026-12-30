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
- **Icon stretched at large text:** a symbol in a `UIButton` or `UIImageView`
  with a fixed width. Use `scaleAspectFit`, let the width grow, and keep the
  field's side padding so the icon does not touch the border.
- **Reduced motion:** `UIAccessibility.isReduceMotionEnabled`.
- **Action above the keyboard:** constrain it to `keyboardLayoutGuide`.
- **Bar that stays:** `navigationItem` in a `UINavigationController`. Look for a
  back button or a title label inside the `UIScrollView`.
- **Keyboard key:** `returnKeyType` with `textFieldShouldReturn`. Number and
  phone pads have no return key.
- **Autofill:** `textContentType`.
- **Kept after the app is killed:** `stateRestorationActivity(for:)` in
  the scene delegate, read back when the scene connects.
- **Guard a swipe down:** `isModalInPresentation`.
