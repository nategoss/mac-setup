# mac-setup

A modular macOS setup script. Run once after a clean install to get back up and running fast.

## Usage

```bash
# Clone and run everything
git clone https://github.com/nategoss/mac-setup.git
cd mac-setup
bash install.sh
```

Or run any module individually:

```bash
bash defaults.sh   # Apply macOS system preferences only
bash node.sh       # Install npm global packages only
bash zsh.sh        # Configure shell prompt and plugins only
```

## What's included

| File | Purpose |
|------|---------|
| `install.sh` | Orchestrator — runs everything in order |
| `Brewfile` | All CLI tools and GUI apps via Homebrew |
| `defaults.sh` | macOS system preferences via `defaults write` |
| `node.sh` | npm global packages |
| `zsh.sh` | Starship prompt, zsh-autosuggestions, zsh-syntax-highlighting, zoxide |

## After setup

1. Restart your Mac to apply all system changes
2. Open Warp or Ghostty and set your preferred terminal as default
3. Sign into apps manually — Cursor, Figma, Bitwarden, GitHub, etc.
4. Customize your Starship prompt: [starship.rs/config](https://starship.rs/config/)

## Customizing

- **Add/remove apps:** edit `Brewfile`
- **Add/remove npm packages:** edit `node.sh`
- **Change system preferences:** edit `defaults.sh`
- **Change shell config:** edit `zsh.sh`
