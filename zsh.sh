#!/bin/bash

# =============================================================================
#  zsh.sh — Shell Configuration
#
#  Configures the Zsh shell with Starship prompt and useful plugins.
#  Starship is a minimal, fast, cross-shell prompt written in Rust —
#  lighter than Oh My Zsh and works well with the modern CLI stack.
#
#  Safe to re-run — each step checks before writing to avoid duplicates.
#
#  To customize your prompt after setup: https://starship.rs/config/
#
#  Usage:
#    bash zsh.sh
# =============================================================================

set -e

ZSHRC="$HOME/.zshrc"

echo "→ Configuring Zsh..."

# --- Starship Prompt ---

if ! command -v starship &>/dev/null; then
  echo "  Installing Starship..."
  brew install starship
fi

# Append the init line only if it's not already in ~/.zshrc
grep -qxF 'eval "$(starship init zsh)"' "$ZSHRC" || \
  echo 'eval "$(starship init zsh)"' >> "$ZSHRC"

echo "  ✓ Starship prompt configured."

# --- zsh-autosuggestions ---
# Fish-style suggestions as you type, based on command history.
# Installed via brew in Brewfile — this just sources it in ~/.zshrc.

AUTOSUGGESTIONS_PATH="$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

if [[ -f "$AUTOSUGGESTIONS_PATH" ]]; then
  grep -qF "zsh-autosuggestions.zsh" "$ZSHRC" || \
    echo "source $AUTOSUGGESTIONS_PATH" >> "$ZSHRC"
  echo "  ✓ zsh-autosuggestions configured."
else
  echo "  ⚠ zsh-autosuggestions not found — run Brewfile install first."
fi

# --- zsh-syntax-highlighting ---
# Highlights valid commands in green and invalid ones in red as you type.
# Must be sourced last — place after all other plugin sources.

SYNTAX_HIGHLIGHTING_PATH="$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

if [[ -f "$SYNTAX_HIGHLIGHTING_PATH" ]]; then
  grep -qF "zsh-syntax-highlighting.zsh" "$ZSHRC" || \
    echo "source $SYNTAX_HIGHLIGHTING_PATH" >> "$ZSHRC"
  echo "  ✓ zsh-syntax-highlighting configured."
else
  echo "  ⚠ zsh-syntax-highlighting not found — run Brewfile install first."
fi

# --- zoxide ---
# Smarter cd. After a few sessions, `z project-name` jumps straight there.
# Installed via brew in Brewfile — this just wires up the shell hook.

grep -qF 'eval "$(zoxide init zsh)"' "$ZSHRC" || \
  echo 'eval "$(zoxide init zsh)"' >> "$ZSHRC"

echo "  ✓ zoxide configured."

echo "  ✓ Zsh configuration done."
echo ""
echo "  Restart your terminal (or run: source ~/.zshrc) to apply changes."
