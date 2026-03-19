#!/bin/bash

# =============================================================================
#  mac-setup.sh — Fresh macOS Setup Script
#  Run this after a clean macOS install to get back up and running fast.
#  Edit the lists below to add/remove anything you want.
# =============================================================================

set -e  # Exit on any error

echo ""
echo "============================================"
echo "   🍎 macOS Setup Script — Starting...     "
echo "============================================"
echo ""

# -------------------------------------------------------
#  1. XCODE COMMAND LINE TOOLS
#     Required for git, compilers, and Homebrew itself.
# -------------------------------------------------------
echo "→ Checking for Xcode Command Line Tools..."
if ! xcode-select -p &>/dev/null; then
  echo "  Installing Xcode Command Line Tools..."
  xcode-select --install
  echo "  ⚠ A dialog should have appeared. Please complete the install, then re-run this script."
  exit 1
else
  echo "  ✓ Already installed."
fi

# -------------------------------------------------------
#  2. HOMEBREW
#     The package manager for everything else.
# -------------------------------------------------------
echo ""
echo "→ Checking for Homebrew..."
if ! command -v brew &>/dev/null; then
  echo "  Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add Homebrew to PATH — handles both Apple Silicon and Intel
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

# -------------------------------------------------------
#  3. CLI TOOLS  (brew install <name>)
#     Add or remove lines as needed.
# -------------------------------------------------------
echo ""
echo "→ Installing CLI tools..."

CLI_TOOLS=(
  git              # Version control
  node             # Node.js + npm
  python           # Python 3
  wget             # File downloads
  curl             # HTTP requests
  jq               # JSON processor (super handy)
  tree             # Directory listings
  gh               # GitHub CLI
  ffmpeg           # Audio/video processing
  imagemagick      # Image manipulation
  mas              # Mac App Store CLI (lets you install MAS apps from terminal)
  zsh-autosuggestions   # Fish-style suggestions for zsh
  zsh-syntax-highlighting
)

for tool in "${CLI_TOOLS[@]}"; do
  # Strip inline comments for the actual brew command
  pkg=$(echo "$tool" | awk '{print $1}')
  echo "  Installing $pkg..."
  brew install "$pkg" || echo "  ⚠ Failed or already installed: $pkg"
done

echo "  ✓ CLI tools done."

# -------------------------------------------------------
#  4. GUI APPS  (brew install --cask <name>)
#     These are full .app applications installed via Homebrew Cask.
# -------------------------------------------------------
echo ""
echo "→ Installing GUI apps..."

GUI_APPS=(

  # ===========================================================
  # BROWSERS & COMMUNICATION  (top 10)
  # ===========================================================
  google-chrome        # The standard — fast, great dev tools
  comet                # New browser by The Browser Company (Arc successor)
  firefox              # Privacy-focused, great for testing CSS
  brave-browser        # Privacy-first Chromium browser
  discord              # Community / gaming / dev communities
  zoom                 # Video calls
  telegram             # Fast cross-platform messaging
  whatsapp             # WhatsApp desktop client
  signal               # Encrypted messaging

  # ===========================================================
  # DEV TOOLS  (top 10)
  # ===========================================================
  visual-studio-code   # The go-to code editor
  cursor               # VS Code fork with built-in AI (Copilot killer)
  warp                 # AI-powered modern terminal
  ghostty              # Fast, native macOS terminal — best iTerm2 alternative
  docker               # Containers — essential for local dev
  tableplus            # Beautiful database GUI (Postgres, MySQL, SQLite, etc.)
  postman              # API testing & documentation
  proxyman             # HTTP/HTTPS proxy debugger (see all network traffic)
  github               # GitHub Desktop — visual Git client
  sf-symbols           # Apple's official icon browser (great for iOS/macOS dev)

  # ===========================================================
  # DESIGN TOOLS
  # ===========================================================
  figma                # The industry standard UX/UI design tool
  framer               # Design + publish real websites — great for vibe coding

  # ===========================================================
  # PRODUCTIVITY & UI  (top 10)
  # ===========================================================
  alttab               # Windows-style cmd+tab with app previews
  rectangle            # Window snapping via keyboard shortcuts
  raycast              # Spotlight replacement — launcher, clipboard, snippets
  bartender            # Tame your menu bar icon chaos
  bettertouchtool      # Customize trackpad gestures, Touch Bar, keyboard
  karabiner-elements   # Remap any key — super powerful keyboard customizer
  appcleaner           # Fully uninstall apps (removes all leftover files)
  amphetamine          # Keep your Mac awake on demand
  the-unarchiver       # Open zip, rar, 7z, tar — everything
  dropover             # Drag-and-drop shelf — hold files mid-drag
  betterdisplay        # Control external monitor brightness, resolution, PIP
  bitwarden            # Open-source password manager (great 1Password alternative)
)

for app in "${GUI_APPS[@]}"; do
  # Skip comment lines
  [[ "$app" == \#* ]] && continue
  [[ -z "$app" ]] && continue
  echo "  Installing $app..."
  brew install --cask "$app" || echo "  ⚠ Failed or already installed: $app"
done

echo "  ✓ GUI apps done."

# -------------------------------------------------------
#  5. NPM GLOBAL PACKAGES
#     Global npm packages installed after Node is set up.
# -------------------------------------------------------
echo ""
echo "→ Installing global npm packages..."

NPM_PACKAGES=(
  typescript                   # TypeScript compiler
  ts-node                      # Run TypeScript directly
  nodemon                      # Auto-restart Node apps on changes
  prettier                     # Code formatter
  @anthropic-ai/claude-code    # Claude Code — agentic coding in your terminal
)

for pkg in "${NPM_PACKAGES[@]}"; do
  echo "  Installing $pkg..."
  npm install -g "$pkg" || echo "  ⚠ Failed: $pkg"
done

echo "  ✓ npm packages done."

# -------------------------------------------------------
#  6. MACOS SYSTEM PREFERENCES (optional tweaks)
#     These use macOS's `defaults` command to apply
#     sensible system settings automatically.
# -------------------------------------------------------
echo ""
echo "→ Applying macOS system tweaks..."

# Show hidden files in Finder
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show all file extensions in Finder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Disable the "Are you sure you want to open this application?" dialog
defaults write com.apple.LaunchServices LSQuarantine -bool false

# Enable tap-to-click on trackpad
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Faster key repeat rate (great for coding)
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Show the ~/Library folder
chflags nohidden ~/Library

# Restart Finder to apply changes
killall Finder 2>/dev/null || true

echo "  ✓ System tweaks applied."

# -------------------------------------------------------
#  7. ZSH SETUP
#     Oh My Zsh for a nicer shell experience.
# -------------------------------------------------------
echo ""
echo "→ Checking for Oh My Zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "  Installing Oh My Zsh..."
  RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  echo "  ✓ Oh My Zsh installed."
else
  echo "  ✓ Already installed."
fi

# -------------------------------------------------------
#  DONE
# -------------------------------------------------------
echo ""
echo "============================================"
echo "  ✅ Setup complete! A few next steps:     "
echo "============================================"
echo ""
echo "  1. Restart your Mac to apply all changes."
echo "  2. Open Warp or Ghostty and set your preferred one as default."
echo "  3. Sign in to: Chrome, Discord, 1Password, etc."
echo "  4. Open VS Code → Cmd+Shift+P → 'Shell Command: Install code in PATH'"
echo "     (so you can type 'code .' in terminal to open projects)"
echo ""
echo "  To add more apps, edit the GUI_APPS or CLI_TOOLS lists in this script."
echo ""
