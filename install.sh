#!/bin/bash

# =============================================================================
#  install.sh — macOS Setup Orchestrator
#
#  Run this after a clean macOS install. It coordinates all setup modules
#  in the right order. Each module can also be run independently.
#
#  Usage:
#    ./install.sh          — run everything
#    bash defaults.sh      — apply only macOS system preferences
#    bash node.sh          — install only npm global packages
#    bash zsh.sh           — configure only the shell prompt
# =============================================================================

set -e  # Exit immediately if any command fails

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ""
echo "============================================"
echo "   🍎 macOS Setup — Starting...            "
echo "============================================"
echo ""

# =============================================================================
#  1. XCODE COMMAND LINE TOOLS
#
#  Required before anything else. Provides git, compilers, and the system
#  libraries that Homebrew depends on. If not installed, a GUI dialog appears
#  and the script exits — re-run once the install finishes.
# =============================================================================

echo "→ Checking for Xcode Command Line Tools..."

if ! xcode-select -p &>/dev/null; then
  echo "  Installing Xcode Command Line Tools..."
  xcode-select --install
  echo ""
  echo "  ⚠ A dialog has appeared to install the Command Line Tools."
  echo "  Complete that install, then re-run this script."
  exit 1
else
  echo "  ✓ Already installed."
fi

# =============================================================================
#  2. HOMEBREW
#
#  The package manager used to install everything in Brewfile.
#  Installs to /opt/homebrew on Apple Silicon, /usr/local on Intel.
#  If already installed, updates package lists before continuing.
# =============================================================================

echo ""
echo "→ Checking for Homebrew..."

if ! command -v brew &>/dev/null; then
  echo "  Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add Homebrew to PATH for this session and future shells.
  # The install path differs between Apple Silicon (arm64) and Intel (x86_64).
  if [[ $(uname -m) == "arm64" ]]; then
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    echo 'eval "$(/usr/local/bin/brew shellenv)"' >> "$HOME/.zprofile"
    eval "$(/usr/local/bin/brew shellenv)"
  fi

  echo "  ✓ Homebrew installed."
else
  echo "  ✓ Already installed. Updating..."
  brew update
fi

# =============================================================================
#  3. BREW BUNDLE
#
#  Installs everything listed in Brewfile — CLI tools and GUI apps — using
#  a single `brew bundle` command. Skips anything already installed.
# =============================================================================

echo ""
echo "→ Installing packages from Brewfile..."

brew bundle --file="$SCRIPT_DIR/Brewfile"

echo "  ✓ Brewfile done."

# =============================================================================
#  4. MODULES
#
#  Each script below handles one focused area of setup and can be re-run
#  independently at any time without affecting the others.
# =============================================================================

echo ""
bash "$SCRIPT_DIR/defaults.sh"

echo ""
bash "$SCRIPT_DIR/node.sh"

echo ""
bash "$SCRIPT_DIR/zsh.sh"

# =============================================================================
#  5. HOMEBREW CLEANUP
#
#  Removes outdated package downloads to free up disk space.
#  brew doctor prints warnings but won't abort the script (|| true).
# =============================================================================

echo ""
echo "→ Cleaning up Homebrew..."

brew cleanup
brew doctor || true

echo "  ✓ Done."

# =============================================================================
#  DONE
# =============================================================================

echo ""
echo "============================================"
echo "  ✅ Setup complete! A few next steps:     "
echo "============================================"
echo ""
echo "  1. Restart your Mac to apply all system changes."
echo "  2. Open Warp or Ghostty and set your preferred terminal as default."
echo "  3. Sign into apps manually — Cursor, Figma, Bitwarden, GitHub, etc."
echo "  4. Customize your Starship prompt: https://starship.rs/config/"
echo ""
