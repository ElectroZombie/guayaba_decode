# Visual Styles

This document records the styles currently implemented in Flutter. Values are hardcoded in source rather than centralized in a design-token file. Update the owning source and this document together for any visual change.

## Theme and typography

- Material 3 is enabled in `lib/main.dart`.
- The color scheme is derived from seed `Color.fromARGB(255, 89, 1, 1)`.
- The declared font family is `Times new roman`; no matching font asset is bundled, so availability and fallback depend on the platform.
- The debug checked-mode banner is disabled.
- The app bar uses `Color.fromARGB(215, 89, 1, 1)` with `Colors.black12` shadow.
- The app-bar title is 20 px and `Color.fromARGB(232, 186, 180, 180)`.

There is no user-selectable light/dark setting. Do not describe the current interface as having a light-mode feature.

## Color inventory

| Use | Current value |
| --- | --- |
| Top action-bar background | `Color.fromARGB(195, 255, 255, 255)` |
| Editor fill | `Color.fromARGB(61, 133, 111, 111)` |
| Editor text | Opaque black, 20 px |
| Editor helper text | Opaque black, 16 px |
| Action icons | `Colors.black87` |
| Action hover | `Color.fromARGB(101, 111, 8, 8)` |
| Method-menu overlay | `Color.fromARGB(99, 104, 58, 183)` |
| Dialog background | `Color.fromARGB(255, 69, 74, 81)` |
| Dialog content | `Colors.black87`, 18 px |
| Active method | Green `Icons.check_box` |
| Inactive method | Red `Icons.cancel` |
| Method-menu labels | Default text color, 15 px |

The active/inactive icons differ in shape as well as color. Preserve both cues when changing method indicators.

## Layout

`decode` composes a vertical `Column`:

1. A top `OverflowBar` with encrypt, decrypt, current method, and method menu.
2. A central `Row` with a left action bar, editor, and right action bar.
3. Left/right bars each receive 10% of screen width; the editor has a tight width of 75% and height of 80% of screen height.

The editor is a multiline `TextFormField` inside a `SingleChildScrollView`. It becomes disabled while the encrypted flag is set. These percentage-based constraints have no documented responsive breakpoint behavior.

The popup inserts dividers between method entries and ends with a disabled `COMING SOON...` row.

## Legacy gradient

`lib/widgets/gradient.dart` defines a vertical gradient from `Color.fromARGB(190, 255, 255, 255)` to `Color.fromARGB(208, 78, 3, 3)`, but its invocation in `decode_widget.dart` is commented out. It is not an active screen background and must not be presented as one.

## Dialogs and labels

- Error dialog title: `ERROR`.
- Information dialog title: `ADVICE`.
- Dialog action: `OK`.
- Status labels: `WRITE THE TEXT` and `TEXT ENCRYPTED`.
- Existing icon buttons have tooltips such as `ENCRYPT`, `DE-ENCRYPT`, `COPY TO CLIPBOARD`, `ERASE ALL`, `LOAD FILE`, and `SAVE FILE`.

Preserve visible-text changes in the user guide where they affect instructions.

## Accessibility and responsive requirements

Current styling has not passed a visual or accessibility audit. In particular, dark dialog backgrounds with `Colors.black87` content require contrast review, fixed percentage sizing requires small-window and text-scale testing, and the unbundled font requires fallback review.

For future UI work:

1. Meet WCAG AA contrast for normal text, large text, icons, focus indicators, and disabled states as applicable.
2. Do not rely on color alone for state.
3. Preserve meaningful tooltips and add semantic labels where tooltip behavior is insufficient for assistive technology.
4. Verify keyboard focus/activation on desktop and screen-reader announcements on supported targets.
5. Test small and large windows, display scaling, long method/status text, and multiline input without clipped actions.
6. Prefer theme-owned tokens for new or refactored styles instead of adding more scattered constants.
7. Obtain explicit user visual confirmation after automated checks; a successful build does not verify appearance.

Planned localization and dynamic theming are tracked in [TODO.md](TODO.md). Contribution review requirements are in [CONTRIBUTING.md](CONTRIBUTING.md).
