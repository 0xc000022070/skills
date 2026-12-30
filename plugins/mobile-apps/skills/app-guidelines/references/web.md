# Web

The names to use, and to search for. A match in a search is a lead, not a
finding: open the screen to confirm.

- **Name, role, state:** real `button` and `label`, then `aria-*`.
- **Announce a change:** `role="status"` or `role="alert"`.
- **Text size blocked by:** `user-scalable=no`, text in `px`, a fixed `height`
  around text.
- **Text cut by:** `text-overflow`, `line-clamp`, `overflow: hidden`.
- **Reduced motion:** `prefers-reduced-motion`.
- **Action above the keyboard:** `interactive-widget=resizes-content` or
  `visualViewport`.
- **Bar that stays:** a header outside the scrolling element, or
  `position: sticky` with a ground, plus `scroll-padding-top` of its height.
- **Keyboard key:** a real `form`, `enterkeyhint`, `inputmode`.
- **Autofill:** `autocomplete`.
- **Kept after the tab is dropped:** `sessionStorage`, never passwords.
- **Guard leaving:** `beforeunload` and the router's own guard.
