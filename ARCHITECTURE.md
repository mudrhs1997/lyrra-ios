# Architecture

This document describes the project's architecture at a conceptual level. It is
a **reference for principles and patterns**, not a catalog of concrete modules
or files. Specific feature names, screens, and APIs change over time; the
structure described here is intended to remain stable.

## Guiding Ideas

The codebase combines two complementary approaches:

- **Clean Architecture** — separation of concerns into layers, with
  dependencies pointing inward toward business logic.
- **Micro Feature Architecture** — each user-facing feature is its own set of
  small, independently buildable modules with clearly separated roles.

The goal is that any single feature can be developed, tested, and run in
isolation, while business rules remain independent of UI and frameworks.

## Layers

Dependencies flow strictly in one direction. A layer may depend on the layers
below it, never the reverse.

```
App      Composition root — wires features together, launches the application.
  │
Feature  Presentation — UI, view models, navigation, feature-local DI.
  │
Domain   Business logic — entities, use cases, repository abstractions.
  ▲
Data     Implementations — repositories, persistence, networking adapters.
  │
Core     Cross-cutting technical capabilities (e.g. networking primitives).
  │
Shared   Foundations reused everywhere — design system, utilities, foundations,
         third-party wrappers.
```

Key rule: **Feature → Domain ← Data**. Features and the data layer both depend
on the Domain's abstractions, but never on each other directly. Everything may
depend on Shared. The Domain depends on nothing above it and knows nothing about
UI or frameworks.

### Why dependencies point inward

The Domain layer defines *what the application does* in terms of entities and
use cases, and declares the abstractions (repository protocols) it needs. Outer
layers supply concrete implementations. This keeps business rules testable and
free of incidental coupling to UI toolkits, network libraries, or storage
engines.

## The Module Boundary: Interface vs. Implementation

Modules are split so that **what others depend on** is separated from **how it
is built**:

| Role            | Purpose                                                       |
|-----------------|--------------------------------------------------------------|
| `Interface`     | Public contracts (protocols, entities, routes) others use.   |
| `Sources`       | Concrete implementation, kept private to the module.         |
| `Testing`       | Shared mocks/stubs that satisfy the interface for tests.     |
| `Tests`         | Unit tests for the implementation.                           |
| `Demo`          | Standalone app to run the module in isolation.               |

Other modules depend only on a module's **Interface**, never its
implementation. This decouples compilation, enables parallel work, and makes
mocking trivial: a `Testing` target provides interface-conforming fakes that any
consumer can use without pulling in real implementations.

Not every module needs every role. Smaller or infrastructural modules may omit
`Demo`, `Testing`, or `Tests`; the principle — public contract separated from
private implementation — still applies.

## Feature Internals (Presentation)

A feature's implementation is organized by responsibility:

- **Coordinator** — owns navigation. It reacts to routing events and decides
  what is shown next; views and view models do not navigate directly.
- **Factory** — constructs and wires objects, hiding concrete types behind the
  feature's interface.
- **Presentation** — the views and their view models.


## Composition and Dependency Injection

Concrete types are assembled at the edges, not referenced across module
boundaries. Each module contributes its registrations; the application acts as
the composition root that brings features together. Consumers resolve
dependencies through interfaces, so an implementation can be swapped (including
for a mock in tests or a demo) without changing call sites.

## Navigation

Navigation is **coordinator-driven**. Features publish route definitions through
their interface and emit route events from their view models. Coordinators
translate those events into actual transitions. Because routes are part of the
public contract, one feature can navigate into another without depending on its
implementation.

## Tooling and Generation

The workspace and all modules are **generated from declarative definitions**
rather than hand-maintained project files. Module creation follows shared
templates so that every module gets a consistent shape (targets, settings,
bundle identifiers, layer wiring) by default. This makes the structure above
cheap to reproduce and hard to drift from.

Toolchain versions are pinned so the project generates and builds reproducibly
across machines, and code formatting is enforced by configuration rather than
convention.

## UI Direction

The presentation layer is **declarative-UI-first**, with the imperative UI
toolkit used only where necessary. New screens are expected to follow the
declarative approach; older screens are migrated incrementally.

## Adding a New Feature (Conceptual Checklist)

1. Define the feature's **Interface**: the contracts and routes others may use.
2. Implement **Sources**: assembly, coordinator, factory, and presentation.
3. Depend only on **Domain interfaces** for business logic; never on other
   features' implementations.
4. Provide **Testing** fakes and **Tests** for the behavior.
5. Add a **Demo** so the feature runs in isolation.
6. Register the feature at the composition root.

## Summary

- Layers separate concerns; dependencies point inward toward business logic.
- Features are micro-modules split into interface, implementation, testing, and
  demo roles.
- Cross-module coupling happens only through interfaces.
- Navigation, DI, and construction are isolated from views and view models.
- Tooling generates and enforces this structure so it stays consistent.
