# Progress

## Status (foundation-001) — not_started (planned)

**Planned in meeting:** 2026-06-22 — see `.claude/meetings/foundation-001.md`.

Bootstrap the lyrra iOS project foundation with **Tuist**. `tuist generate` builds the workspace from
declarative `Project.swift` manifests; a shared `Tuist/ProjectDescriptionHelpers` template (invokable
via `tuist scaffold`) encodes the per-module Interface/Sources/Testing/Tests/Demo shape. First
generation produces App + Shared/DesignSystem + a thin Home `Feature → Domain ← Data` vertical slice,
proving the dependency rule at the App composition root. Toolchain pinned via `mise`; bundle prefix
`io.lyrra`.

- **Chosen approach:** Tuist (over XcodeGen and SPM-only) — only option delivering ARCHITECTURE.md's
  declarative generation + shared module templates + pinned tooling natively.
- **Scope:** scaffold + vertical slice. **Lint:** SwiftFormat + SwiftLint.
- **Verification (when built):** `./init.sh` = `mise install` → `tuist generate` → build → test →
  `swiftformat --lint .` → `swiftlint --strict`, all passing from a clean checkout.
- **Next step:** implement foundation-001 (no code exists yet — this is the first unit of work).

**Open:** lyrra product identity still unstated; Home slice is intentionally product-agnostic and will
be replaced when the first real feature is planned. Tool versions to be pinned at implementation time.
