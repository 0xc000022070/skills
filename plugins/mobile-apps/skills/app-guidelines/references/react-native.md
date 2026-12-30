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
  Its `keyboardVerticalOffset` is the height of what sits above it.
- **Bar that stays:** the navigator's header, or a `View` with the top inset
  above the `ScrollView`. Look for a back button or a title as the first
  children of the `ScrollView`.
- **Clock and battery:** `StatusBar` with `barStyle`, or `expo-status-bar`.
  With neither, a light screen can get white icons on white.
- **Field in use:** `TextInput` draws no focus mark. Change its border from
  `onFocus` and `onBlur`.
- **Keyboard key:** `returnKeyType` with `onSubmitEditing`.
- **Autofill:** `autoComplete`.
- **Kept after the process is killed:** nothing built in. Use the storage
  library the app has; with none, report it as not kept.
- **Guard back:** `BackHandler` on Android, and the navigation library's own
  guard for swipes.
