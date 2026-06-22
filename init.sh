#!/usr/bin/env bash
#
# init.sh — single, restartable entry point for the lyrra-ios workspace.
#
# Pipeline:
#   mise install        -> install pinned toolchain (Tuist, SwiftFormat, SwiftLint)
#   tuist generate      -> generate the Xcode workspace from the manifests
#   tuist build         -> build the workspace
#   tuist test          -> run every test target
#   swiftformat --lint  -> verify formatting
#   swiftlint --strict  -> verify lint (warnings fail)
#
# Idempotent: safe to re-run from any state. Fails fast on the first error.

set -euo pipefail

cd "$(dirname "$0")"

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$1"; }

if ! command -v mise >/dev/null 2>&1; then
    cat >&2 <<'EOF'
error: `mise` is not installed but is required to pin the toolchain.

Install it, then re-run ./init.sh:
  curl https://mise.run | sh
  # or: brew install mise
See https://mise.jdx.dev/getting-started.html
EOF
    exit 1
fi

step "Installing pinned toolchain (mise install)"
# Trust this repo's .mise.toml so a fresh clone bootstraps without manual steps.
mise trust >/dev/null
# Install only the tools this project pins, so an unrelated tool in a developer's
# global mise config can't break bootstrapping. Versions come from .mise.toml.
mise install tuist swiftformat swiftlint

# Run every tool through `mise exec` so the pinned versions are used
# regardless of whether the caller's shell has mise activated.
run() { mise exec -- "$@"; }

step "Generating Xcode workspace (tuist generate)"
run tuist generate --no-open

step "Building workspace (tuist build)"
run tuist build

step "Running tests (tuist test)"
run tuist test

step "Checking formatting (swiftformat --lint .)"
run swiftformat --lint .

step "Linting (swiftlint --strict)"
run swiftlint --strict

step "All checks passed."
