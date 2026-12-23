# Roadmap

Current package version: **3.2.3**. Priorities are ordered by correctness, security, and release readiness. Detailed acceptance criteria live in [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md).

## Completed milestones

### Current feature set

- [x] Core pivot/gap (Method 1) and sequential (Method 3) transformation implementations.
- [x] Two-entry method selector with method state indicators; entry 2 currently aliases Method 3.
- [x] Manual encrypt/decrypt actions and encrypted-state indicator.
- [x] Plain-text loading, UTF-8 save-dialog integration, and clipboard actions.
- [x] Material 3 theme and hardcoded visual style inventory.
- [x] CryptMap output indices bounded by the loaded character-list length.

These entries describe code present in the checkout, not a claim that it has passed runtime verification. Known defects and stale tests are recorded in [AUDIT.md](AUDIT.md).

### Documentation refactor — 2026-12-11

- [x] Establish the canonical `docs/` filenames required by ElectroZombie basics.
- [x] Consolidate root-level and lowercase duplicate documents.
- [x] Assign one owner per fact and cross-link related documents.
- [x] Separate user, developer, architecture, style, audit, legal, and roadmap concerns.
- [x] Remove malformed markers and unsupported feature/security claims.

### Verification and release readiness — 2026-12-23

- [x] **T1 — Establish a coherent verification baseline.** Aligned method registry (2 methods), fixed async test setup, ran format/analysis/tests; results recorded in [AUDIT.md](AUDIT.md).
- [x] **T4 — Improve failure handling.** `DecryptionException` thrown on failure; UI catches and shows clear error dialogs; tests for malformed ciphertext added.
- [x] **T6 — Repair file handling.** `loadFileContent` decodes `.docx` via `DocxDecoder`, rejects `.doc`; `saveFile` writes genuine `.docx` via `DocxEncoder` and `.txt`; returns `SaveOutcome` (saved/cancelled/error); malformed file tests added.
- [x] **T5 — Add explicit licensing.** MIT `LICENSE` file added at repo root; docs reference it.
- [x] **T2 — Verify the Linux target.** Release build completed, binary launched, main window renders under X11/Impeller; visual confirmation recorded in [AUDIT.md](AUDIT.md).

## High priority: verification and release readiness

All high-priority items (T1, T4, T6, T5, T2) are complete. Remaining:

- [ ] **T3 — Resolve the security scope.** Keep the application explicitly educational/casual or integrate reviewed authenticated encryption before claiming suitability for sensitive data.
- [ ] **T7 — Prepare Android distribution.** Replace example identifiers as appropriate and configure authorized release signing without committing credentials.

## Medium priority: robustness and product features

- [ ] **T8 — Expand algorithm tests.** Add exhaustive symbol reversibility, malformed ciphertext, empty/single-character inputs for every supported method, Unicode behavior, deterministic fixtures, and compatibility vectors.
- [ ] **T9 — Add settings and optional text history.** Design persistence and privacy behavior before implementation; update [DB_DESIGN.md](DB_DESIGN.md) if a database is selected.
- [ ] **T10 — Add sharing and additional file formats** after their security and dependency implications are reviewed.
- [ ] **T11 — Add user-defined character mappings or additional methods** with versioned compatibility vectors.

## Low priority: enhancements

- [ ] **T12 — Add localization and accessibility reviews.**
- [ ] **T13 — Evaluate Material You/dynamic theming** without regressing the visual rules in [STYLES.md](STYLES.md).
- [ ] **T14 — Evaluate cloud synchronization.** Document any selected provider in `SAAS.md`, threat-model network handling, and update [DB_DESIGN.md](DB_DESIGN.md).
- [ ] **T15 — Evaluate a separate desktop companion application** only if the Linux target does not meet the use case.

## Release planning

No future release dates are committed here. A release candidate must close its high-priority verification and security items first.

| Candidate | Intended scope |
| --- | --- |
| **3.3.0** | T1–T8: coherent methods, verified baseline, explicit security scope, robust files, legal and signing readiness |
| **3.4.0** | Selected items from T9–T11 after design and dependency review |
| **4.0.0** | Only for an intentional breaking product, compatibility, or UI change—not merely a collection of routine features |

Tag a release only after its changes are committed, documented, and verified. Do not create retroactive or intermediate tags without a maintainer decision.
