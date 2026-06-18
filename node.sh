#!/bin/bash

# =============================================================================
#  node.sh — npm Global Packages
#
#  Installs globally available npm packages after Node is set up.
#  Keep this list short — project-level dependencies belong in package.json.
#  Safe to re-run — npm skips packages that are already current.
#
#  Usage:
#    bash node.sh
# =============================================================================

set -e

echo "→ Installing global npm packages..."

NPM_PACKAGES=(
  npm                        # Update npm itself — the brew-installed version is often behind
  pnpm                       # Fast, disk-efficient npm alternative — uses a shared content cache
  typescript                 # TypeScript compiler (tsc)
  ts-node                    # Run TypeScript files directly without a compile step
  nodemon                    # Auto-restart Node apps when files change during development
  prettier                   # Opinionated code formatter — set once, works everywhere
  @anthropic-ai/claude-code  # Claude Code — agentic AI coding in your terminal
)

for pkg in "${NPM_PACKAGES[@]}"; do
  # Strip inline comments so only the package name is passed to npm
  p=$(echo "$pkg" | awk '{print $1}')
  [[ -z "$p" || "$p" == \#* ]] && continue
  echo "  Installing $p..."
  npm install -g "$p" || echo "  ⚠ Failed: $p"
done

echo "  ✓ npm packages done."
