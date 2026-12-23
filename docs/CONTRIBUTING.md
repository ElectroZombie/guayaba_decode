# Contributing to Guayaba Decode

Thank you for contributing. Keep changes focused, verify claims against the current source, and be respectful and constructive in issues, reviews, and discussions.

## Before you start

1. Read the [developer guide](README.md) for setup and validation.
2. Check [TODO.md](TODO.md) and [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md) for existing priorities.
3. Search existing issues before opening a duplicate.
4. Discuss ambiguous product behavior, cryptographic changes, new dependencies, licensing changes, or destructive migrations with the maintainer first.

For bug reports, include the operating system, Flutter version, device, exact reproduction steps, expected and actual behavior, and relevant logs or screenshots. Do not attach private text, credentials, or sensitive ciphertext. Report security concerns privately through the [maintainer's GitHub profile](https://github.com/ElectroZombie) rather than publishing exploitable details in a new issue.

## Development workflow

1. Fork and clone the repository, or create a branch in an authorized checkout.
2. Use a focused branch name:
   - `feature/short-description`
   - `fix/short-description`
   - `docs/short-description`
   - `refactor/short-description`
   - `test/short-description`
3. Make the smallest complete change, including callers, tests, assets, configuration, and owning documentation affected by it.
4. Run the relevant checks from [README.md](README.md#verify). Do not claim that unrun checks passed.
5. Commit logical steps with a clear message and open a pull request describing the motivation, scope, validation, remaining risks, and related issues.

Do not include generated build directories, machine-local SDK paths, credentials, or unrelated formatting changes.

## Code and documentation conventions

- Follow [Effective Dart](https://dart.dev/effective-dart), the existing Flutter patterns, and the configured lint rules.
- Use descriptive names, focused functions, immutable/`const` values where appropriate, and doc comments for supported public interfaces.
- Preserve error handling that prevents data loss and validation at file, platform, and other trust boundaries.
- Follow [ARCHITECTURE.md](ARCHITECTURE.md) for layer boundaries, method registration, state management, and file handling.
- Follow [STYLES.md](STYLES.md) for visual tokens and accessibility. Visible changes require user visual confirmation in addition to automated checks.
- Add or update tests for non-trivial logic. Encryption changes need round-trip, empty/single-character, Unicode, malformed-input, and cross-method coverage as applicable.
- Keep canonical documentation in `docs/` using the ownership rules in [AGENTS.md](AGENTS.md). Link to the owning document rather than duplicating facts.
- Update [AUDIT.md](AUDIT.md) for security-relevant changes and [DB_DESIGN.md](DB_DESIGN.md) before introducing persistent database schemas.

## Commits and releases

Use [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` user-facing functionality;
- `fix:` a bug fix;
- `docs:` documentation only;
- `style:` formatting without behavior changes;
- `refactor:` restructuring without intended behavior changes;
- `test:` test additions or corrections;
- `chore:` maintenance.

Keep one logical change per commit. Semantic-version tags belong only on committed, documented, verified milestones—not generated output or intermediate states. Release planning is owned by [TODO.md](TODO.md).

## Pull request checklist

- [ ] The change is scoped and does not overwrite unrelated work.
- [ ] Architecture and style conventions are preserved or intentionally updated.
- [ ] Relevant tests and static checks were run and reported honestly.
- [ ] New behavior has appropriate test coverage.
- [ ] Visible changes include screenshots or other visual evidence and still require user confirmation.
- [ ] Owning documentation and cross-links are current.
- [ ] New dependencies and distribution changes have been license-reviewed.
- [ ] No secrets, private content, local paths, or generated build artifacts were added.

## Licensing and attribution

This project is licensed under the MIT License. See the [LICENSE](../LICENSE) file for the complete license text. Submitting a contribution does not by itself grant redistribution or sublicensing rights.

By contributing, you confirm that you have the right to submit your work. Identify copied or adapted third-party material and preserve its notices. Do not contribute code under incompatible terms. New dependencies require review of their license and transitive obligations before merge, and required notices must be included when the application is distributed.

## Questions and priorities

Use issues for reproducible bugs and feature requests, and pull-request discussions for implementation review. Current contribution needs are prioritized in [TODO.md](TODO.md), with acceptance criteria in [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md).
