#!/bin/bash
# latte-term — a fast, light-themed macOS terminal setup.
# Installs: Starship prompt, eza, bat, zsh plugins, JetBrainsMono Nerd Font,
# and the Catppuccin Latte profile for Terminal.app.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
MARKER="# >>> latte-term >>>"

echo "☕ latte-term installer"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required. Install it from https://brew.sh and re-run." >&2
  exit 1
fi

echo "→ Installing tools via Homebrew..."
brew install starship eza bat zsh-autosuggestions zsh-syntax-highlighting
brew install --cask font-jetbrains-mono-nerd-font

echo "→ Installing Starship config..."
mkdir -p "$HOME/.config"
if [ -f "$HOME/.config/starship.toml" ]; then
  cp "$HOME/.config/starship.toml" "$HOME/.config/starship.toml.bak"
  echo "  (existing starship.toml backed up to starship.toml.bak)"
fi
cp "$REPO_DIR/starship.toml" "$HOME/.config/starship.toml"

echo "→ Updating ~/.zshrc..."
if grep -qF "$MARKER" "$HOME/.zshrc" 2>/dev/null; then
  echo "  (already configured, skipping)"
else
  cat >> "$HOME/.zshrc" <<'EOF'

# >>> latte-term >>>
eval "$(starship init zsh)"
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
alias ls="eza --icons"
alias ll="eza -l --icons --git"
alias cat="bat --paging=never"
export BAT_THEME="OneHalfLight"
# syntax highlighting must be sourced last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# <<< latte-term <<<
EOF
fi

echo "→ Installing Catppuccin Latte profile for Terminal.app..."
open "$REPO_DIR/catppuccin-latte.terminal"
sleep 2
osascript <<'EOF' || echo "  (couldn't set profile automatically — pick 'catppuccin-latte' in Terminal > Settings > Profiles)"
tell application "Terminal"
  set font name of settings set "catppuccin-latte" to "JetBrainsMonoNLNerdFontMono-Regular"
  set font size of settings set "catppuccin-latte" to 14
  set default settings to settings set "catppuccin-latte"
  set startup settings to settings set "catppuccin-latte"
end tell
EOF

echo ""
echo "✅ Done! Open a new Terminal window to enjoy your setup."
