# Architecture

This document describes the current checkout, not historical branches or planned behavior. Security and correctness risks are assessed in [AUDIT.md](AUDIT.md); visual values are owned by [STYLES.md](STYLES.md).

## System context

Guayaba Decode is a local Flutter application with Android and Linux runners. It transforms text in memory, reads user-selected files, writes through the platform file picker, and uses the system clipboard. It has no application backend, network protocol, database, external SaaS integration, or supported public API.

The main external boundaries are:

- Flutter framework and Material widgets;
- `provider` for method-selection notifications;
- `file_picker` for platform file dialogs;
- `txt_docx` for attempted Word-document extraction;
- bundled assets in `assets/`.

Direct dependency constraints are defined in `pubspec.yaml`; developer setup is in [README.md](README.md).

## Source layout and responsibilities

| Path | Responsibility |
| --- | --- |
| `lib/main.dart` | Application composition, Material theme, and provider creation |
| `lib/views/my_home_page.dart` | Screen state: text controller, helper text, encrypted flag, and asset-load trigger |
| `lib/widgets/decode_widget.dart` | Editor layout, status heuristic, and shared error dialog |
| `lib/widgets/overflow_bar_widget.dart` | Encrypt/decrypt, clipboard, erase, load, and save actions |
| `lib/widgets/popup_menu_item_list_widget.dart` | Method menu and placeholder entry |
| `lib/widgets/gradient.dart` | Legacy gradient widget; its call is commented out in the current screen |
| `lib/providers/crypt_method_provider.dart` | Selected menu number and method-icon notifications |
| `lib/services/guayaba_decode_package.dart` | Asset loading, salt formatting, transformations, and method registry |
| `lib/services/file_picker_service.dart` | File selection, reading, and UTF-8 save bytes |
| `lib/structs/cryptmap.dart` | Forward/reverse character-map generation |
| `lib/models/data_model.dart` | Generated maps plus pivot and gap values |
| `lib/models/icon_model.dart` | Active/inactive icon and color state |
| `lib/utils/tuple.dart` | Generic two-value container used by the method registry |
| `assets/chars.json` | Ordered output-character alphabet |
| `assets/images/logo.png` | Application logo asset |

## State and initialization

`MyApp` creates one `CryptMethodProvider`. `MyHomePage` owns the editor text, helper text, and `flagCrypt`; the provider owns only `typeEncrypt` and notification of method-icon changes.

`MyHomePage.initState()` calls `GuayabaDecode.load()`. That method starts asynchronous loading of `assets/chars.json` and initializes the static `CryptMap`, but it is declared `void` and internally marked `async`, so callers cannot await completion. This initialization behavior is current design; its race risk is tracked in the audit.

The character asset currently contains **33,029 entries and 33,029 unique characters**, ordered from U+3041 through U+FA2D. Its ordering is compatibility-sensitive and must not be changed casually.

## Method registry

The active `methodsMap` has two entries:

| Menu key | Encryption function | Decryption function |
| --- | --- | --- |
| 1 | `encryptMethod1` | `decryptMethod1` |
| 2 | `encryptMethod3` | `decryptMethod3` |

`encryptMethod2` remains as an empty stub and is not registered; there is no corresponding `decryptMethod2` implementation. Consequently, menu entry 2 is an alias for Method 3, not a separate position-based algorithm. The popup also displays a disabled `COMING SOON...` item.

The registry stores loosely typed `Function` objects inside nested `Tuple` instances and an `IconModel` for each entry. New work should preserve or intentionally improve this contract while updating all menu, provider, and test callers.

## Transformation model

`CryptMap` creates source characters for code points 0 through 255. Forward maps (`mAsciiUni`) associate those source characters with entries from `charList`; reverse maps (`mUniAscii`) associate output characters back to source characters.

All three map-generation routines use modulo `charList.length` for output indices. `generateMap` selects a pivot and an odd gap, `generateSimpleMap` selects a pivot with gap 1, and `regenerateMap` reconstructs a sequence from supplied pivot/gap values. Map generation iterates 256 times per call.

The transformation routines index Dart strings by UTF-16 code-unit position and expect source characters to exist in the 0–255 forward map. They do not provide general Unicode plaintext support.

### Method 1

1. Use a supplied salt or generate a 16-code-unit value.
2. Generate a pivot/gap map.
3. Replace each supported input character using the forward map.
4. Append the pivot character before the body and the gap character after it.
5. If the salt was generated automatically, prefix those 16 code units to the result.

Decryption extracts the automatic salt when present, reads pivot and gap from the remaining ciphertext, regenerates the map, and reverses body characters. If decryption throws or ciphertext is too short, it returns the input unchanged; the UI compares output with input to show an error.

### Method 3

1. Use a supplied salt or generate a 16-code-unit value.
2. Generate a simple pivot map with gap 1.
3. Replace supported input characters and prefix the pivot character.
4. Prefix an automatically generated salt to the result.

Decryption extracts the salt, regenerates the simple map, skips the pivot character, and reverses the remaining characters. Errors return the original input.

### Salt and randomness

`generateSalt()` uses `Random.secure()`. When a non-empty salt is passed to map generation, `_getSecureRand()` instead returns deterministic `Random(seed)`, where the seed is computed from salt code units. Automatic encryption always supplies a salt to map generation, so this deterministic path is the normal path.

A salt is public formatting/metadata, not a secret key or proof of cryptographic security. See [AUDIT.md](AUDIT.md) for the implications.

## User-action data flow

### Encrypt

1. The user enters text and presses the `ENCRYPT` icon.
2. The action rejects empty input or text already flagged as encrypted.
3. The selected registry function transforms the text.
4. `textCallback` replaces the controller, sets `TEXT ENCRYPTED`, toggles the flag, and disables the editor.

Text does **not** encrypt as the user types. `onChanged` only updates state using the first-character heuristic.

### Decrypt

1. The user selects a menu entry and presses `DE-ENCRYPT`.
2. The action requires the encrypted flag.
3. The corresponding registry function processes the entire text.
4. Identical input/output is treated as failure; otherwise the editor becomes writable with `WRITE THE TEXT`.

### Status detection

`watchFirstChar()` attempts ASCII encoding of only the first character. A non-ASCII first character marks content as encrypted; an ASCII first character marks it as plain. This heuristic is used while editing and after loading a file.

### Clipboard and erase

Clipboard copies the current controller text and shows a confirmation dialog. Erase clears text and resets helper/encrypted state without a confirmation prompt.

## File architecture

- The picker offers `txt`, `doc`, and `docx` extensions.
- `.txt` content is read with `File.readAsString()`.
- `.doc`/`.docx` content is passed to `DocxDecoder`, but the resulting byte stream is piped to `stdout` rather than returned as document text.
- Saving UTF-8 encodes the controller content and passes bytes to `FilePicker.saveFile` with `output` as the default filename. Choosing `.doc` or `.docx` does not serialize a genuine Word document.
- Cancellation of the save dialog currently returns `true`; the UI does not await or report the returned success value.

These behaviors define the current implementation, not supported-format guarantees. Their release impact is recorded in [AUDIT.md](AUDIT.md).

## Platform integration

- **Android:** Gradle/AGP/Kotlin configuration lives under `android/`. Build, compatibility, and signing notes are owned by [README.md](README.md).
- **Linux:** the CMake runner builds `guayaba_decode`, links Flutter and GTK 3 through pkg-config, and creates a relocatable bundle with assets and libraries.
- **State outside memory:** only user-selected output files and platform clipboard contents. No application-managed persistence exists; see [DB_DESIGN.md](DB_DESIGN.md).

## Extension points

A new transformation requires a coherent encrypt/decrypt pair, registry entry, menu behavior, icon state, known-answer and edge-case tests, compatibility documentation, and an audit update. A new file format requires actual serializer/parser behavior, untrusted-input handling, user-visible errors, and tests. Contribution workflow is owned by [CONTRIBUTING.md](CONTRIBUTING.md).
