# Missing Elements

This document records the acceptance criteria behind [TODO.md](TODO.md). It does not duplicate the roadmap's feature descriptions. Priorities reflect current release risk.

## High priority

| Roadmap item | Missing element | Done when |
| --- | --- | --- |
| [T1](TODO.md#high-priority-verification-and-release-readiness) | Coherent method contract and verification evidence | Registry, menu, implementation, and tests agree; initialization is awaitable; formatting, analysis, and tests have dated results with failures triaged. |
| [T2](TODO.md#high-priority-verification-and-release-readiness) | Linux runtime evidence | The release bundle builds, the app launches, and the user visually confirms encode, decode, file, and clipboard workflows. |
| [T3](TODO.md#high-priority-verification-and-release-readiness) | Safe security boundary | User-facing text states the intended security scope and sensitive-data use is either excluded or implemented with reviewed authenticated encryption and key management. |
| [T4](TODO.md#high-priority-verification-and-release-readiness) | Unambiguous failure behavior | Transformation failures cannot silently return apparently successful output, state remains safe on errors, and users receive actionable messages. |
| [T5](TODO.md#high-priority-verification-and-release-readiness) | Project license or proprietary terms | Authorized legal text exists and distribution/contribution documentation points to it consistently. |
| [T6](TODO.md#high-priority-verification-and-release-readiness) | Genuine file workflows | Every advertised input/output format round-trips correctly; cancellation and errors are distinct; malformed and unsupported files have tests. |
| [T7](TODO.md#high-priority-verification-and-release-readiness) | Android release identity and signing | Production identifiers are approved, release signing uses authorized protected credentials, and a distributable artifact is verified. |

## Medium priority

| Roadmap item | Missing element | Done when |
| --- | --- | --- |
| [T8](TODO.md#medium-priority-robustness-and-product-features) | Compatibility and adversarial test coverage | Every supported method has edge-case and exhaustive-symbol tests plus stable known-answer vectors; unsupported input behavior is explicit. |
| [T9](TODO.md#medium-priority-robustness-and-product-features) | Settings/history design | Retention, deletion, privacy, storage format, and schema (if any) are documented and tested before release. |
| [T10](TODO.md#medium-priority-robustness-and-product-features) | Sharing/format design | Each new integration has platform behavior, error handling, license review, and tests. |
| [T11](TODO.md#medium-priority-robustness-and-product-features) | Mapping compatibility | Custom mappings and methods carry version information and known-answer tests so old ciphertext remains interpretable. |

## Low priority

| Roadmap item | Missing element | Done when |
| --- | --- | --- |
| [T12](TODO.md#low-priority-enhancements) | Localization and accessibility coverage | Supported locales, keyboard/focus behavior, contrast, scaling, and screen-reader labels are reviewed. |
| [T13](TODO.md#low-priority-enhancements) | Dynamic-theme rules | Theme tokens and accessibility behavior are added to [STYLES.md](STYLES.md) and visually verified. |
| [T14](TODO.md#low-priority-enhancements) | Cloud threat and provider design | Any provider, data residency, credentials, retention, and network controls are documented before integration. |
| [T15](TODO.md#low-priority-enhancements) | Companion-application use case | A maintainer-approved need and distribution plan exist. |

## Intentional non-elements

- No database is currently needed; see [DB_DESIGN.md](DB_DESIGN.md).
- No public programmatic API is currently supported, so `API.md` is intentionally absent.
- No external SaaS provider is currently integrated, so `SAAS.md` is intentionally absent.
