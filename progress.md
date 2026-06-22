# Progress

## Status (foundation-001) — passing

**Built:** 2026-06-23 — branch `feature/tuist-foundation`, issue
[#1](https://github.com/mudrhs1997/lyrra-ios/issues/1), PR pending review/merge.

Bootstrapped the Tuist-generated workspace with the full `Feature → Domain ← Data` Home vertical slice.
`./init.sh` runs the whole pipeline and exits 0; the dependency rule is enforced by the manifests and
wired at the App composition root (`App/Sources/CompositionRoot.swift`).

- **Delivered:** `.mise.toml` (Tuist 4.59.2, SwiftFormat 0.59.1, SwiftLint 0.63.3);
  `Tuist/ProjectDescriptionHelpers/Module.swift` helper encoding the Interface/Sources/Testing/Tests/Demo
  shape with `io.lyrra.*` IDs; `tuist scaffold` template; manifests for App + Shared/DesignSystem +
  Feature/Home + Domain + Data; Home slice (Domain entity/use case/repo protocol → Data repo impl →
  Home Coordinator/Factory/View/ViewModel); a test per module; SwiftLint/SwiftFormat configs; `init.sh`;
  `.gitignore` for generated artifacts.
- **Verification (actual):** `./init.sh` exit 0 — `tuist generate` (App+DesignSystem+Home+Domain+Data) →
  `tuist build` (Build Succeeded) → `tuist test` (7 tests pass, incl. Home VM asserting the use case is
  invoked). Lead independently re-ran `swiftformat --lint .` (0/29 require formatting) and
  `swiftlint --strict` (0 violations, 26 files) — both clean. No `.xcodeproj`/`.xcworkspace` tracked.
- **Review:** Critic **APPROVED**, no blockers; architecture conformance verified.
- **Deviation:** `init.sh` scopes `mise install tuist swiftformat swiftlint` (not bare `mise install`)
  because the machine's global mise pins a broken `python@3.14`; pinned versions still come from
  `.mise.toml`. Documented in-script.

**Follow-ups (non-blocking nits from review):**
- Targets build in **Swift 5 language mode** despite the Swift 6.2 manifest (`SWIFT_VERSION = 5.0` in
  generated projects). Decide whether to pin `SWIFT_VERSION = 6.0` in the `Module` helper.
- `HomeItem` / Domain protocols are not `Sendable`; turning on strict concurrency (above) will surface
  this. Add `Sendable` then.
- `HomeRoute` + `HomeCoordinator` exist but the coordinator is transient (deallocated after
  `makeHomeView()`); the first feature with real routing must retain the coordinator.

**Open:** lyrra product identity still unstated; the Home slice is intentionally product-agnostic and
will be replaced when the first real feature is planned.

---

## History

### Planned — 2026-06-22 (see `.claude/meetings/foundation-001.md`)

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
