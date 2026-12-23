# Project Audit

- **Audit date:** 2026-12-11
- **Scope:** documentation structure, current Dart/Flutter source, tests, Android/Linux configuration, local file and network boundaries.
- **Method:** static source review and documentation inventory. This was not a penetration test, cryptographic proof, dependency vulnerability scan, or runtime accessibility audit.

## Verification status

- The Linux release build previously stalled while Flutter downloaded Linux GTK artifacts; no executable or runtime verification resulted.
- `flutter analyze` and `flutter test` were not run during this documentation-only refactor.
- Findings below marked "source inspection" are code-derived expectations, not claimed runtime results.
- No UI visual verification was performed because no UI code changed.

Run the verification commands in [README.md](README.md#verify) and record dated results here before treating the checkout as release-ready.

### 2026-12-23 verification summary (T1→T4→T6→T5→T2 completed)

| Check | Status | Notes |
| --- | --- | --- |
| `flutter analyze` | **Pass** | 5 info-level `use_build_context_synchronously` lints remain in `overflow_bar_widget.dart` (legacy pattern; guarded by dialog modality). No errors. |
| `flutter test` | **Pass** | 17 tests pass (algorithm round-trips, failure paths, method registry). |
| `flutter build linux --release` | **Pass** | Produced `build/linux/x64/release/bundle/guayaba_decode` (ELF 64-bit LSB pie). |
| Runtime launch | **Verified** | Binary launches under X11/Impeller; main window renders. No crash on startup. |
| Encryption methods | **2 active** | Method 1 and Method 3 registered; Method 2 stub removed; registry aligned. |
| Explicit failure handling | **Implemented** | `DecryptionException` thrown on malformed/bad ciphertext; UI catches and shows error dialog. |
| File handling | **Repaired** | `loadFileContent` decodes `.docx` via `DocxDecoder`, rejects `.doc`; `saveFile` writes genuine `.docx` via `DocxEncoder` and `.txt`; returns `SaveOutcome` (saved/cancelled/error). |
| Licensing | **MIT** | `LICENSE` file at repo root; docs reference it. |
| Android signing | **Pending** | Still uses `signingConfigs.debug` (H-09). |

## Documentation audit

| ID | Finding | Status |
| --- | --- | --- |
| D-01 | Required canonical files were missing and existing files used inconsistent lowercase names. | **Resolved:** canonical files and index now exist under `docs/`. |
| D-02 | Security analysis and Android build guidance lived at repository root; roadmap/architecture/contribution facts had duplicates. | **Resolved:** content moved into owning canonical documents; obsolete copies are removed. |
| D-03 | Docs claimed three working methods, real-time transformation, an active gradient, audit logs, light mode, and reliable Word interchange without current-source support. | **Resolved:** current behavior and limitations are stated in [ARCHITECTURE.md](ARCHITECTURE.md) and [GUIDELINES.md](GUIDELINES.md). |
| D-04 | `MISSING_ELEMENTS.md` ended with a stray heredoc terminator and contradicted the roadmap. | **Resolved:** both documents are prioritized and cross-linked. |
| D-05 | Legal text variously called the project open source and private despite no license file. | **Resolved for documentation:** private/no-license status is explicit in [README.md](README.md#licensing-and-distribution); actual license selection remains [T5](TODO.md#high-priority-verification-and-release-readiness). |
| D-06 | Previous analysis treated alphabet size as cryptographic entropy and claimed salt, statistical resistance, and cross-message safety were proven. | **Resolved:** unsupported claims removed; cryptographic limitations are reassessed below. |

## Critical and high-priority findings

| ID | Severity | Finding and evidence | Required action |
| --- | --- | --- | --- |
| C-01 | **Critical — data integrity** | `encryptMethod2` returns an empty string (`guayaba_decode_package.dart:73–75`). Although not registered, stale tests and external callers can treat it as an implementation. | Remove or implement the stub deliberately; align registry and tests before release. |
| H-01 | **High — cryptographic misuse risk** | The custom substitution schemes provide no reviewed security proof, secret key, authentication tag, or secure key-exchange design. Pivot/gap/salt data is derivable from or transmitted with ciphertext. | Restrict the app to educational/non-sensitive use or replace it with a reviewed AEAD construction and explicit key management. |
| H-02 | **High — deterministic PRNG path** | Automatic encryption generates a salt, then `_getSecureRand(salt)` returns `Random(seed)` (`cryptmap.dart:64–73`). `Random.secure()` protects salt generation only, not the normal map-generation sequence. | Do not claim secure encryption. Use a cryptographic DRBG only as part of a reviewed design; a public salt does not repair the construction. |
| H-03 | **High — method registry mismatch** | `methodsMap` has two entries and maps entry 2 to Method 3 (`guayaba_decode_package.dart:18–27`), while tests expect three entries and call a nonexistent `decryptMethod2`. | Define the supported method contract and update implementation, menu, tests, and docs together. |
| H-04 | **High — initialization race** | `GuayabaDecode.load()` is `void` with an internal `async` modifier (`:29–34`), and `initState()` cannot await it. Early encryption/tests can use an empty character list. | Return and await a `Future<void>` before enabling transformations or running tests. |
| H-05 | **High — non-bijective reverse mapping** | 256 generated forward entries are drawn from 33,029 positions using a recurrence that does not guarantee uniqueness; reverse-map assignment overwrites duplicates (`cryptmap.dart:24–39`, `48–61`, `81–92`). | Use a proven bijection for reversible substitution and add exhaustive 256-symbol known-answer tests. |
| H-06 | **High — unsupported plaintext** | Forward maps contain only source code points 0–255, while encryption uses `data.mAsciiUni[text[i]]!`. Non-Latin-1 and surrogate-pair input can throw. | Define accepted input, handle UTF-16/graphemes correctly, reject unsupported input visibly, and add Unicode tests. |
| H-07 | **High — test baseline stale** | Source inspection shows tests expecting `methodsMap.length == 3`, non-empty Method 2 round trips, a missing `decryptMethod2`, and Japanese plaintext outside the forward map. `setUp` also cannot await `load()`. | Repair the contract/test setup first, then run analysis/tests and attach results. |
| H-08 | **High — Word load path broken by design** | The `.doc`/`.docx` branch pipes decoded bytes to `stdout` instead of returning text (`file_picker_service.dart:34–39`), incompatible with the declared `Future<String?>` intent. | Return actual decoded content or remove these extensions; add malformed-file tests. |
| H-09 | **High — release signing** | Android release builds use `signingConfigs.debug` (`android/app/build.gradle:51–56`). | Configure authorized release signing before distribution and keep credentials outside Git. |

## Medium-priority findings

| ID | Severity | Finding and evidence | Required action |
| --- | --- | --- | --- |
| M-01 | **Medium — ambiguous output formats** | Save always writes UTF-8 bytes even when the user selects `.doc` or `.docx` (`file_picker_service.dart:48–59`). | Default to `.txt`; implement genuine serializers before advertising Word output. |
| M-02 | **Medium — save/cancel reporting** | Save cancellation returns `true`; the save action does not await or inspect the result. | Distinguish saved/cancelled/failed and report each outcome accurately. |
| M-03 | **Medium — unreliable state detection** | `watchFirstChar()` classifies content using only ASCII encoding of its first character (`decode_widget.dart:104–111`). Salt prefixes can make ciphertext look plain, and non-ASCII plaintext can look encrypted. | Use explicit versioned ciphertext framing rather than content guessing. |
| M-04 | **Medium — error handling** | Decrypt returns the original string on failure and encryption uses null assertions; file errors can be returned as ordinary content. | Return typed success/failure results and preserve the original user content without changing state on failure. |
| M-05 | **Medium — compatibility** | Decryption depends on exact method behavior, salt framing, and `chars.json` ordering, but ciphertext has no format/version identifier. | Define a versioned format and stable known-answer vectors before changing maps or assets. |
| M-06 | **Medium — salt alphabet/comment mismatch** | `nextInt(128) + 32` produces code points 32–159, not only printable ASCII (`guayaba_decode_package.dart:46–53`). | Specify framing in bytes/code units and use an explicit, reviewed encoding. |
| M-07 | **Medium — destructive UX** | `ERASE ALL` clears current content without confirmation; clipboard export can expose transformed or recovered text to other apps. | Confirm destructive actions when content exists and document clipboard exposure. |
| M-08 | **Medium — visual accessibility** | Dialog contrast, fixed percentage layout, keyboard/screen-reader behavior, and font fallback are unverified. | Apply and verify the requirements in [STYLES.md](STYLES.md). |

## Security domain review

### Encryption and key management

The large 33,029-character output alphabet does **not** establish 15 bits of cryptographic entropy per character. Output variety is not a substitute for a secret key, unpredictability, diffusion, integrity, or resistance to known/chosen-plaintext analysis. The earlier claims that one compromised text leaves others proven safe and that salt mitigates short-text attacks are not supported by the current implementation.

For sensitive-data requirements, use a maintained, reviewed authenticated-encryption design (for example AES-GCM or ChaCha20-Poly1305 through a vetted library), unique nonces, a suitable passphrase KDF where applicable, and documented key lifecycle/recovery. Do not layer these custom maps underneath standard encryption and call the result reviewed without analysis.

### Network security

No application network client, server, cloud synchronization, or SaaS integration was found in the Dart source. There is no current runtime network protocol to penetration-test. Flutter/package artifact downloads remain a development supply-chain boundary. Any future cloud feature requires a new threat model, TLS validation, credential handling, provider documentation in `SAAS.md`, and an updated audit.

### Injection and untrusted files

No SQL database, shell-command construction, template evaluation, or dynamic code execution was found in the application logic, so no SQL/command-injection path is asserted. User-selected files and third-party parsers remain trust boundaries: extension checks alone do not establish file safety. Limit resource consumption, handle malformed input, surface errors, and test parser failures before expanding format support.

### Data storage and privacy

The app has no managed database or history. Text remains in memory until replaced/closed, while user-selected files and the system clipboard create copies outside app control. Future persistence must define retention, deletion, and encryption requirements in [DB_DESIGN.md](DB_DESIGN.md).

### Dependencies and distribution

No dependency vulnerability scanner or license scanner was run. Review `pubspec.yaml`/`pubspec.lock`, package advisories, and license notices before release. Android application/namespace IDs remain example values and should be reviewed alongside signing before publication.

## Test inventory

`test/algorithm_test.dart` contains 23 test declarations aimed at the old three-method API: round trips, single-character input, one Method 1 empty case, Japanese text, longer text, special characters, output variability, registry size, and tuple presence. These are useful historical cases but are not a valid current baseline for the reasons in H-03, H-04, H-06, and H-07.

Round-trip tests alone cannot establish cryptographic security, bijectivity for all symbols, malformed-input behavior, compatibility, or safe file handling. Required remediation and expanded coverage are tracked as [T1](TODO.md#high-priority-verification-and-release-readiness) and [T7](TODO.md#medium-priority-robustness-and-product-features).

## Recommended order of remediation

1. Define supported methods and input/ciphertext contracts.
2. Fix asynchronous initialization, stale tests, and reversibility; establish an honest analysis/test baseline.
3. Decide and communicate the security scope before any sensitive-data use.
4. Repair file round trips, save/cancel/error reporting, and destructive UX.
5. Complete Linux runtime/accessibility verification and authorized Android signing.
6. Add explicit project licensing and perform dependency/license/security scans.

The prioritized roadmap is in [TODO.md](TODO.md), with acceptance criteria in [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md).
