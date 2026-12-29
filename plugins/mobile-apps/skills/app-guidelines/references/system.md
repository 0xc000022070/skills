# System behaviour

Contents: Back and state, Edges and sizes, Permissions, Notifications, Icons
and launch.

## Back and state

- System back closes the keyboard, then the top layer, then goes up. On iOS
  the edge swipe works on every pushed screen.
- On Android, back is handled with the current back APIs. For apps targeting
  Android 16, `onBackPressed` is no longer called on Android 16 devices.
- Coming back from another app, a lock or a long pause returns to the same
  place with the same content. Test with the process killed.
- Rotating, folding and resizing keep the place, the scroll and the text.
- A deep link or notification opens its exact target, and back from there goes
  somewhere sensible.

| Platform | Kept after the process is killed | Stopping back or a swipe down |
| --- | --- | --- |
| Compose | `rememberSaveable`, `SavedStateHandle`; plain `remember` is lost on rotation too | `BackHandler`, `PredictiveBackHandler` |
| Android Views | `onSaveInstanceState`, `SavedStateHandle` | `OnBackPressedCallback` |
| SwiftUI | `@SceneStorage`, for small values that are not sensitive | `interactiveDismissDisabled` |
| UIKit | `stateRestorationActivity(for:)` | `isModalInPresentation` |
| Flutter | `RestorationMixin` | `PopScope` |
| React Native | saved by the app or its navigation library | `BackHandler`, and the navigation library's own guard |

A long draft goes to the app's own storage on every platform.

## Edges and sizes

- Nothing essential sits under a notch, system bar, home indicator or
  keyboard. The last item of a list scrolls clear of any fixed bar.
- Android 16 as target means edge to edge with no way out. Check the
  navigation bar in both gesture and button modes.
- Every action exists in both orientations and both fold states. Large screens
  do not get a letterboxed phone, and lines of text stay under about 75
  characters.
- Light and dark both work, including web views, the splash and system bars.

## Permissions

- Ask when the person uses the feature that needs it, never at first launch
  for everything.
- Need less: a system picker for photos and contacts, coarse location before
  precise, while in use before always.
- The system text says what for, with the benefit: "Scans the receipt you
  point at", not "Needs camera access".
- A screen before the prompt may explain. It does not imitate the prompt or
  push for a yes, and on Android it can be dismissed.
- After a no, the app goes on: another way to do it (type the address), and a
  link to settings where the feature is, not a nagging dialog.
- Handle every answer: once, partial photos, approximate location, revoked
  later.

## Notifications

- Ask after the person has seen why they would want them. The app works fully
  without them.
- Each kind can be turned off by itself; on Android, one channel per kind.
- Marketing needs its own opt-in, and an opt-out inside the app.
- Private content does not show on a locked screen by default.

## Icons and launch

- Android has adaptive and monochrome icons, checked on a real launcher. On
  iOS, check the dark and tinted versions.
- The launch screen matches the first screen, with no text that needs
  translating and no added delay.

Sources: [Android core app quality](https://developer.android.com/docs/quality-guidelines/core-app-quality),
[Android 16 changes](https://developer.android.com/about/versions/16/behavior-changes-16),
[Android permissions](https://developer.android.com/training/permissions/requesting),
[Apple HIG](https://developer.apple.com/design/human-interface-guidelines/).
