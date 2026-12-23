# Guayaba Decode User Guide

Guayaba Decode is an experimental Flutter text-transformation app. It can encode supported text into the Guayaba output alphabet and attempt to reverse that transformation.

> **Security warning:** these custom algorithms are not reviewed cryptography and do not provide authenticated encryption or secret key management. Do not use them for passwords, financial or medical records, private keys, confidential communications, or other sensitive data. See [AUDIT.md](AUDIT.md).

## Installation

No signed end-user installer or store release is currently documented. Obtain a build from the maintainer, or ask a developer to build the Android or Linux target using [README.md](README.md). Android release packages must not be distributed with the current debug signing setup.

## Current features and limits

- Manual encode/decode actions using the toolbar icons.
- Two visible method choices, numbered 1 and 2.
- Method 1 uses the pivot/gap transformation; method 2 currently invokes the same implementation as internal Method 3 and is not a distinct algorithm.
- Plain-text file selection and UTF-8 output through the save dialog.
- Clipboard copy and erase actions.
- An encrypted-state indicator that disables the editor after encoding.

The app does not currently provide an audit log, settings screen, selectable light mode, text history, sharing, cloud sync, or three distinct working algorithms. Transformation is **not** performed in real time as you type.

## Encode text

1. Open Guayaba Decode.
2. Choose a method from the arrow beside the displayed method number.
3. Type or paste text into the editor.
4. Press the encryption icon (`ENCRYPT`).
5. Keep the complete output unchanged, including its prefix and final characters.
6. Use `COPY TO CLIPBOARD` or `SAVE FILE` to export it.

Empty input is rejected. After encoding, the editor displays `TEXT ENCRYPTED` and becomes read-only. Use `ERASE ALL` to clear the current text and reset the state; this action does not ask for confirmation, so export anything you need first.

## Decode text

1. Keep a copy of the original ciphertext.
2. Select the same visible method used for encoding.
3. Enter the complete ciphertext and press `DE-ENCRYPT`.
4. If decoding succeeds, the editor becomes writable and displays `WRITE THE TEXT`.
5. Copy or save the recovered text.

If the result is unchanged and the app reports failure, do not overwrite the original ciphertext. Salt and method metadata do not constitute a password, and there is no account recovery mechanism.

## Files

### Recommended workflow

Use `.txt` for the most predictable behavior. Select `LOAD FILE`, choose the text file, and confirm the `CONTENT LOADED` dialog. Use `SAVE FILE` to write UTF-8 text.

### Word formats

Although the picker lists `.doc` and `.docx`, the current implementation does not reliably return decoded Word content to the editor. Saving with those extensions writes UTF-8 text bytes rather than a genuine Word document. Do not rely on Word interchange in this version.

### Automatic encrypted-state detection

After loading or editing text, the app guesses whether it is encrypted by inspecting only the first character. This heuristic can be wrong. If it prevents decoding, do not alter the ciphertext to work around it; keep the original and report the problem.

## Clipboard and privacy

`COPY TO CLIPBOARD` makes the current text available to other applications through the system clipboard. Clear sensitive clipboard content according to your operating system's facilities. The app itself does not maintain an audit log or history.

## FAQ

### Does text encode as I type?

No. Typing only updates the editor/status heuristic. Press `ENCRYPT` to transform it.

### Are there three encryption methods?

No, not in the current checkout. Two entries are visible, and entry 2 aliases the sequential implementation. An old position-based Method 2 is only an empty stub.

### Is the output secure because it contains a salt?

No. A salt is not a secret key, and the current implementation uses deterministic random sequences when salting a map. The output must not be treated as secure encrypted storage.

### Can I enter any Unicode plaintext?

No. The current forward map covers source code points 0–255 only. Unsupported characters can cause failures. Output characters come from the bundled Guayaba alphabet.

### What happens if I choose the wrong method?

Decoding can fail or produce incorrect output. Keep the original ciphertext and retry only with a copy.

### Why did my `.docx` file not load correctly?

This is a known implementation limitation, not a supported round-trip Word workflow. Extract plain text with a trusted document editor and use `.txt` instead.

### Why does a saved `.docx` file not open as a Word document?

The save action writes UTF-8 text bytes regardless of the selected extension. Save as `.txt` instead.

## Troubleshooting

| Symptom | What to do |
| --- | --- |
| `WRITE THE TEXT FIRST` | Enter text before encoding or copying. |
| `THE TEXT IS ALREADY ENCRYPTED` | Decode the current text or erase/reset before starting again. |
| `THE TEXT HAS NOT BEEN ENCRYPTED YET` | The state flag is off; the first-character heuristic may have misclassified loaded content. Preserve the text and report the issue. |
| `THE DE-ENCRYPT HAS FAILED` | Keep the original, verify the method and complete ciphertext, and try again with a copy. |
| File loads as an error message | Use plain UTF-8 `.txt`; the current loader can return decoder/I/O error strings as content. |
| Save appears to do nothing | Check the selected destination and permissions. Cancellation and some failures are not reported reliably in this version. |
| Text or controls overflow | Window-size and accessibility behavior has not been verified; report the screen size and a screenshot without private content. |

## Support

Contact the maintainer through the [ElectroZombie GitHub profile](https://github.com/ElectroZombie). Include the app version, operating system, reproduction steps, and non-sensitive sample text. Never submit passwords, private documents, or sensitive ciphertext.

Developer contribution rules are in [CONTRIBUTING.md](CONTRIBUTING.md).
