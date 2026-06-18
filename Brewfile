# =============================================================================
#  Brewfile — Homebrew Package List
#
#  Managed by Homebrew Bundle. Install everything with:
#    brew bundle
#
#  Check what's missing without installing:
#    brew bundle check
#
#  Remove anything no longer listed here:
#    brew bundle cleanup --force
#
#  Entries prefixed with `brew` are CLI tools.
#  Entries prefixed with `cask` are GUI apps.
# =============================================================================


# =============================================================================
#  CLI TOOLS
# =============================================================================

# --- Core Languages & Runtimes ---
brew "git"        # Version control — installed via brew to stay current
brew "node"       # JavaScript runtime — required by npm and most JS tooling
brew "bun"        # Fast all-in-one JS runtime, bundler, and package manager
brew "python"     # Python 3 — brew version avoids the ancient system Python

# --- Network & Data ---
brew "wget"       # Download files from the command line
brew "curl"       # Transfer data with URLs — used throughout scripts
brew "jq"         # Parse, filter, and transform JSON in the terminal
brew "tree"       # Print directory structure as an indented tree

# --- GitHub & App Store CLIs ---
brew "gh"         # GitHub CLI — PRs, Actions, cloning without a browser
brew "mas"        # Mac App Store CLI — install App Store apps from terminal

# --- Modern Unix Replacements ---
brew "bat"        # Drop-in cat replacement with syntax highlighting
brew "eza"        # Drop-in ls replacement with color, icons, and Git status
brew "fd"         # Friendlier find — faster, saner syntax, respects .gitignore
brew "ripgrep"    # Faster grep — alias it to rg and never look back
brew "fzf"        # Interactive fuzzy finder — pairs well with zoxide
brew "zoxide"     # Smarter cd — learns your directories, jump with z
brew "lazygit"    # Full Git TUI — staging, rebasing, stashing without typing
brew "yazi"       # Terminal file manager with image preview

# --- Media Processing ---
brew "ffmpeg"       # Convert, trim, and compress audio and video
brew "imagemagick"  # Resize, convert, and manipulate images in scripts

# --- Shell & Prompt ---
brew "starship"                  # Minimal, fast, cross-shell prompt (configured in zsh.sh)
brew "zsh-autosuggestions"       # Fish-style command suggestions as you type
brew "zsh-syntax-highlighting"   # Highlights commands in real time while typing


# =============================================================================
#  GUI APPS  (Homebrew Cask)
#
#  Note: do not automate signing into any of these apps. Authentication
#  should stay manual to avoid fighting macOS privacy and keychain prompts.
# =============================================================================

# --- Browsers ---
cask "google-chrome"  # Primary browser — best DevTools, widest extension support
cask "comet"          # New browser from The Browser Company (Arc successor)
cask "firefox"        # Privacy-focused, great for cross-browser CSS testing
cask "brave-browser"  # Chromium-based browser with built-in ad blocking

# --- Communication ---
cask "discord"    # Communities, dev servers, and gaming
cask "signal"     # Encrypted messaging — the one actually worth using
cask "telegram"   # Fast cross-platform messaging
cask "whatsapp"   # WhatsApp desktop client
cask "zoom"       # Video calls — still the standard for most meetings

# --- Development ---
cask "cursor"         # Primary editor — VS Code fork with AI built in
cask "warp"           # AI-powered terminal with modern UX
cask "ghostty"        # Fast native macOS terminal — keep both, pick your favorite
cask "docker"         # Containers — easy to ignore when not actively needed
cask "github"         # GitHub Desktop — visual Git client for quick diffing
cask "tableplus"      # Database GUI for Postgres, MySQL, SQLite, and more
cask "bruno"          # Open-source API client — offline-first Postman replacement
cask "proxyman"       # HTTP/HTTPS proxy debugger — see all network traffic live
cask "sf-symbols"     # Apple's official icon browser — essential for iOS/macOS dev

# --- AI ---
cask "ollama"     # Run LLMs locally — great for offline or private experimentation
cask "lm-studio"  # GUI for downloading and running local language models

# --- Design ---
cask "figma"    # Industry-standard UI/UX design and prototyping
cask "framer"   # Design and publish real websites — great for vibe coding

# --- Productivity ---
cask "raycast"              # Spotlight replacement — launcher, clipboard, snippets
cask "rectangle"            # Keyboard-driven window snapping and layout management
cask "alttab"               # Windows-style Cmd+Tab switcher with live app previews
cask "hiddenbar"            # Hides overflow menu bar icons — free Bartender alternative
cask "bettertouchtool"      # Customize trackpad gestures and keyboard shortcuts
cask "karabiner-elements"   # Low-level key remapper — remap anything on any keyboard
cask "amphetamine"          # Prevent your Mac from sleeping during long tasks
cask "dropover"             # Temporary drag-and-drop shelf — hold files while navigating

# --- Utilities ---
cask "betterdisplay"  # Software control of external monitor brightness and resolution
cask "bitwarden"      # Open-source password manager — self-hostable, cross-platform
cask "stats"          # Free menu bar system monitor — CPU, RAM, network, disk
cask "devutils"       # Offline developer tools — JSON, base64, JWT, hashing, and more
cask "imageoptim"     # Drag-and-drop image compression — run before committing assets
cask "keka"           # Archive utility — opens zip, rar, 7z, tar, and more
cask "pearcleaner"    # Open-source app uninstaller — removes all leftover files cleanly
