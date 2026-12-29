# Accessibility

Contents: Seeing it, Touching it, Hearing it, Moving and timing, Signing in,
Where to look in code.

## Seeing it

- Text contrast is at least 4.5:1. Large text (18pt, or 14pt bold), icons that
  carry meaning and the borders of controls are at least 3:1. Measure in every
  theme, including placeholders, captions and text on brand colours.
- Text follows the system size up to at least 200%. The layout reflows, the
  screen scrolls, and nothing essential is cut, covered or lost.
- Scaling is not switched off or capped to save a layout. Fixed-height boxes
  around text are the usual cause: use a minimum height. A cap is only for
  system-like chrome with no room to grow, such as tab bar labels, and the
  full name stays available another way.
- Colour is never the only sign of a state, an error or a chart series. Add a
  shape, an icon or a word.

## Touching it

- Targets are at least 44pt on iOS and 48dp on Android, and do not overlap. A
  small icon keeps its size and gets a larger touch area. Pointer targets are
  at least 24px.
- Every swipe, drag, long press or shake has a visible control that does the
  same.
- An action fires when the finger lifts, so sliding away cancels it.
- Controls near the edge do not fight the system back gesture.

## Hearing it

- Every control has a name, a role and a state. An icon-only button is named
  by its action: "Delete photo", not "trash", "button" or a file name.
- The name does not repeat the role, and it contains the visible text, so
  voice control works.
- State is exposed as state (selected, checked, expanded, disabled, busy), not
  only drawn. The active tab is the one most often forgotten.
- A tappable area made from a plain box needs the button role. Prefer the
  platform's real button.
- A row is read once as one item, in the order it is seen, and actions inside
  it can still be reached. Decoration is skipped.
- What changes without a tap is announced: an error, a result count, "saved",
  loading finished.
- When a sheet or dialog opens, focus moves into it and what is behind cannot
  be reached. On closing, focus returns to where it was.

## Moving and timing

- With reduced motion on, movement becomes a fade or nothing. Feedback that
  something changed stays.
- Nothing flashes more than three times a second. Anything that moves by
  itself for over five seconds can be paused.
- A message with an action, such as undo, stays long enough to be read and
  reached with a screen reader, or the action also exists elsewhere.
- Sound and vibration always have a visible equivalent. Video has captions.

## Signing in

- Paste, password managers and one-time code autofill work in every sign-in
  field. No puzzle or memory test is the only way in.
- The same thing is not asked twice in one flow. Fill it in or offer it.

## Where to look in code

| | Names, roles, states | Scaling blocked | Reduced motion |
| --- | --- | --- | --- |
| React Native | `accessibilityLabel`, `accessibilityRole`, `accessibilityState` | `allowFontScaling={false}`, `maxFontSizeMultiplier` | `AccessibilityInfo`, `useReducedMotion` |
| Flutter | `Semantics`, `semanticLabel`, bare `GestureDetector` | `TextScaler.noScaling` | `MediaQuery.disableAnimationsOf` |
| Compose | `contentDescription`, `Modifier.semantics`, `stateDescription`; `clickable` without a `role` | text sized in `dp` | the system animator scale |
| Android Views | `android:contentDescription`, `labelFor`, `stateDescription` | `textSize` in `dp` | the system animator scale |
| SwiftUI | `accessibilityLabel`, `accessibilityAddTraits`, bare `onTapGesture` | `.font(.system(size:))`, `dynamicTypeSize` | `accessibilityReduceMotion` |
| UIKit | `accessibilityLabel`, `accessibilityTraits`, bare gesture recognizers | fonts without `adjustsFontForContentSizeCategory` | `UIAccessibility.isReduceMotionEnabled` |
| Web | real `button` and `label`, `aria-*` | `user-scalable=no`, text in `px` | `prefers-reduced-motion` |

To announce a change: `liveRegion` in Compose and Flutter semantics,
`accessibilityLiveRegion` in Views and in React Native on Android,
`AccessibilityNotification.Announcement` in SwiftUI (iOS 17),
`UIAccessibility.post` in UIKit, `role="status"` on the web.

A count of these is a lead, not a finding. Open the screen to confirm.

Sources: [WCAG 2.2](https://www.w3.org/TR/WCAG22/),
[WCAG applied to mobile apps](https://www.w3.org/TR/wcag2mobile-22/),
[Apple](https://developer.apple.com/design/human-interface-guidelines/accessibility),
[Android](https://developer.android.com/guide/topics/ui/accessibility).
