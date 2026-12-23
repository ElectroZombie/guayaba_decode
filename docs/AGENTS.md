# AGENTS.md

## ElectroZombie basics (always)

Load the `electrozombie-basics` skill at the start of every user request, before any other action.

## Scope

These instructions apply to the entire repository. Start with [README.md](README.md), then read the document that owns the area being changed. Use the Graphify map when available; if it is missing, stale, or cannot answer the question, inspect the relevant source directly.

## Canonical documentation

Keep canonical documents in `docs/` and use these exact filenames. Do not create parallel lowercase, root-level, or similarly named copies.

| Document | Responsibility |
| --- | --- |
| [README.md](README.md) | Developer entry point, setup, build, run, test, documentation index, licensing |
| [GUIDELINES.md](GUIDELINES.md) | End-user installation, usage, features, FAQ, troubleshooting, support |
| [TODO.md](TODO.md) | Prioritized roadmap and completed milestones |
| [AUDIT.md](AUDIT.md) | Development-phase, security, network, injection, and documentation audits |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Contribution workflow, conventions, review, legal obligations |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Software, platform, data-flow, and algorithm architecture |
| [DB_DESIGN.md](DB_DESIGN.md) | Database status and, if introduced, schema and relationships |
| [STYLES.md](STYLES.md) | Visual tokens, widget styling, and accessibility requirements |
| [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md) | Prioritized gaps and acceptance criteria linked to the roadmap |
| [AGENTS.md](AGENTS.md) | Instructions for AI agents |

Create `API.md` only if a public programmatic API is introduced. Create `SAAS.md` only if an external SaaS provider is integrated. Each fact has one owning document; other documents link to it instead of repeating it.

## Working rules

1. Run the task through `ponytail`: make the smallest complete change and leave appropriate validation.
2. Use relevant technology skills when their trigger conditions apply.
3. Ask before making ambiguous product, security, distribution, or destructive choices.
4. Read existing changes carefully and do not overwrite unrelated work.
5. Keep the Graphify map synchronized when it is available and functional.
6. Update the owning documentation in the same logical step as the code, assets, configuration, workflows, styles, dependencies, or licensing it describes.
7. Review [TODO.md](TODO.md) and [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md) when finishing work; keep both prioritized and cross-linked.
8. Validate documentation links and commands affected by the change. Run the relevant software checks listed in [README.md](README.md) for code changes.
9. UI, style, layout, window, and visible-text changes also require explicit user visual confirmation before they are considered complete.

## Project guardrails

- Preserve compatibility with `assets/chars.json`; changing it can affect decryption compatibility.
- Treat encryption changes as security-sensitive. Add round-trip and edge-case tests and record findings in [AUDIT.md](AUDIT.md).
- Do not describe planned features as implemented. Verify feature claims against the current source.
- Keep machine-local SDK paths and credentials out of committed documentation and source.
- Follow [ARCHITECTURE.md](ARCHITECTURE.md) for structural decisions and [STYLES.md](STYLES.md) for visual decisions.

## Git and milestones

- Commit each logical step only with the user's authorization, using the configured global `user.name` and `user.email`; do not replace them with repository-local identities.
- Use focused Conventional Commit messages as described in [CONTRIBUTING.md](CONTRIBUTING.md).
- Tag only committed, documented, meaningful roadmap milestones with semantic versions and descriptive annotated messages. Never tag initial setup, generated output, or intermediate work.
- Do not rewrite history or mutate Git state unless the user has authorized the specific operation.

## Legal

Follow the licensing, attribution, and distribution rules in [README.md](README.md#licensing-and-distribution) and the contributor obligations in [CONTRIBUTING.md](CONTRIBUTING.md#licensing-and-attribution).
