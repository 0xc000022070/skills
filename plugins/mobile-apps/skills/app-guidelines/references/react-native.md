# React Native

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** `accessibilityLabel`, `accessibilityRole`,
  `accessibilityState`.
- **Announce a change:** `accessibilityLiveRegion` on Android,
  `AccessibilityInfo.announceForAccessibility` on iOS.
- **Text size blocked by:** `allowFontScaling={false}`, `maxFontSizeMultiplier`,
  a fixed `height` around text.
- **Text cut or shrunk by:** `numberOfLines`, `ellipsizeMode`,
  `adjustsFontSizeToFit`.
- **Reduced motion:** `AccessibilityInfo` or `useReducedMotion`.
- **Action above the keyboard:** `KeyboardStickyView` from
  `react-native-keyboard-controller` if installed, else `KeyboardAvoidingView`.
- **Keyboard key:** `returnKeyType` with `onSubmitEditing`.
- **Autofill:** `autoComplete`.
- **Kept after the process is killed:** nothing built in. Use the storage
  library the app has; with none, report it as not kept.
- **Guard back:** `BackHandler` on Android, and the navigation library's own
  guard for swipes.
