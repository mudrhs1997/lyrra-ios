# Planning Meeting: foundation-001 — Tuist project foundation + vertical slice

- **Date:** 2026-06-22
- **Area:** foundation
- **Status:** decided
- **Participants:** user, Claude

## Goal (user-visible behavior)

A developer can clone the repo and run `./init.sh` to deterministically generate the Xcode
workspace, build the **lyrra** app, run all tests, and pass formatting/lint checks — with zero
hand-maintained `.xcodeproj`/workspace files in source control. Running the generated **App** launches
a SwiftUI Home screen whose content is produced by a Domain use case backed by a Data repository,
demonstrating the architecture's `Feature → Domain ← Data` rule wired at the App composition root.

**In scope:**
- Tuist set up with toolchain pinned via `mise` (`.mise.toml` / `.tuist-version`).
- A shared `Tuist/ProjectDescriptionHelpers` module template encoding the per-module target shape
  (Interface / Sources / Testing / Tests / Demo), invokable via `tuist scaffold`.
- First generation produces: **App** (SwiftUI), **Shared/DesignSystem** (Interface + Sources + Tests),
  and a thin **Home** vertical slice — `Feature/Home` (Coordinator + Factory + View + ViewModel),
  `Domain` (1 entity, 1 use case, 1 repository protocol), `Data` (repository implementation).
- `init.sh`: `mise install` → `tuist generate` → build → test → `swiftformat --lint .` →
  `swiftlint --strict`.
- Bundle prefix **`io.lyrra`** (e.g. `io.lyrra.App`, `io.lyrra.DesignSystem`, `io.lyrra.Home`).

**Out of scope:**
- Any real product feature beyond the placeholder Home slice.
- CI configuration, Tuist remote/cloud cache, code signing for distribution.
- Demo apps for every module (the scaffold template *supports* Demo; only add a Demo target where
  it pays off — not required for foundation-001 "done").

## Options considered

### Option A — Tuist  ✅ chosen
- How it works: Declarative `Project.swift` manifests per module + shared
  `Tuist/ProjectDescriptionHelpers` encoding the module template once; `tuist generate` builds the
  `.xcworkspace`, `tuist scaffold` stamps new modules. Toolchain pinned via `mise` + `.tuist-version`.
- Pros: Only option that natively delivers all three ARCHITECTURE.md promises — declarative
  generation, **shared module templates/scaffolding**, and pinned reproducible tooling. First-class
  support for the 5-role per-module target shape and standalone Demo apps. Build cache for CI.
- Cons: Heaviest tool to learn; another binary to pin; Swift manifests carry more ceremony than YAML.
- Effort / risk: **M.** Risk: Tuist version drift — mitigated by `mise` pinning.

### Option B — XcodeGen  ❌ not chosen
- How it works: Declarative `project.yml`; `xcodegen generate` produces `.xcodeproj`.
- Pros: Simplest declarative generator; plain YAML; very stable; tiny learning curve.
- Cons: No first-class module scaffolding/templates — the doc's "shared templates" degrade into
  copy-pasted YAML or a homegrown script; 5-role modules + Demo apps get verbose; no build cache.
- Effort / risk: **S–M.** Risk: "hard to drift from" goal erodes as YAML is duplicated per module.

### Option C — SPM-only Swift Package workspace  ❌ not chosen
- How it works: One/nested `Package.swift`; each module = targets; open the package directly in Xcode,
  no generated `.xcodeproj`.
- Pros: Native Apple tooling, no extra binary; `swift build`/`swift test` in CI without Xcode;
  excellent for pure library modules and isolation.
- Cons: App target, Demo apps, asset catalogs, and multiple iOS app shells don't live cleanly in pure
  SPM — forces a hybrid `.xcodeproj` for the App anyway; weakest fit for "generated workspace."
- Effort / risk: **S** now, **M** later when App/Demo shells force a hybrid.

## Decision

**Tuist (Option A).** It is the only approach where ARCHITECTURE.md's three explicit requirements —
*"generated from declarative definitions,"* *"module creation follows shared templates,"* and
*"toolchain versions are pinned"* — are delivered natively rather than reinvented. The steeper tool
cost is paid once at the foundation, after which every new module is cheaper via `tuist scaffold`.
User additionally chose the **scaffold + vertical slice** scope (prove `Feature → Domain ← Data` on day
one rather than scaffold-only), **SwiftFormat + SwiftLint** for formatting/lint, and bundle prefix
**`io.lyrra`**.

## Implementation plan

1. Pin toolchain: add `.mise.toml` (or `.tuist-version`) pinning Tuist, SwiftFormat, SwiftLint.
2. Add `Tuist/ProjectDescriptionHelpers` with a `Module` helper encoding the per-module target shape
   (Interface / Sources / Testing / Tests / Demo) and consistent `io.lyrra.*` bundle IDs.
3. Add a `tuist scaffold` template for new modules that uses the helper.
4. Author manifests: `App` (SwiftUI, `io.lyrra.App`), `Shared/DesignSystem`, `Feature/Home`,
   `Domain`, `Data`.
5. Implement the Home vertical slice: Domain entity + use case + repository protocol; Data repository
   implementation; `Feature/Home` Coordinator + Factory + View + ViewModel; wire concretes at the App
   composition root.
6. Add a minimal test per module (DesignSystem, Home VM, Domain use case) so `tuist test` is meaningful.
7. Add `swiftlint` + `swiftformat` config files.
8. Write `init.sh`: `mise install` → `tuist generate` → `tuist build` → `tuist test` →
   `swiftformat --lint .` → `swiftlint --strict`. Make it idempotent and the single restartable entry.
9. Add `.gitignore` for generated `*.xcodeproj`/`*.xcworkspace` and Tuist derived output.

## Verification plan

- `./init.sh` completes successfully from a clean checkout (generate → build → test → format-lint →
  lint all pass).
- `tuist generate` produces a workspace with App + DesignSystem + Home + Domain + Data targets.
- Launching the App shows the Home screen rendering content produced by the Domain use case via the
  Data repository (manual run, or a Home ViewModel test asserting the use case is invoked).
- A grep confirms no `.xcodeproj`/`.xcworkspace` is tracked in git (generated, ignored).
- `swiftformat --lint .` and `swiftlint --strict` report no violations.

## Open questions / risks

- Product identity for **lyrra** is still unstated; the Home slice is deliberately product-agnostic
  (placeholder entity) and can be replaced once the first real feature is planned.
- Exact pinned versions of Tuist/SwiftFormat/SwiftLint to be chosen at implementation time (latest
  stable as of build date), recorded in `.mise.toml`.
- `init.sh` assumes `mise` is available; it should fail fast with an install hint if not.
