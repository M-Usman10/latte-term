# beautiful-mac-terminal ☕

A beautiful, **light-themed** macOS terminal setup with virtually zero added latency (~20ms shell startup).

![demo](demo.gif)

## What you get

- **[Catppuccin Latte](https://github.com/catppuccin/catppuccin)** — a warm light theme for Terminal.app
- **[Starship](https://starship.rs)** — fast prompt with git, python & node info
- **[JetBrainsMono Nerd Font](https://www.nerdfonts.com)** — clean font with icons
- **[eza](https://github.com/eza-community/eza)** & **[bat](https://github.com/sharkdp/bat)** — prettier `ls` and `cat`
- **zsh-autosuggestions** & **zsh-syntax-highlighting**

## Install

```sh
git clone https://github.com/M-Usman10/beautiful-mac-terminal.git && cd beautiful-mac-terminal && ./install.sh
```

Then open a new Terminal window. That's it!

## Requirements

- macOS with [Homebrew](https://brew.sh)
- zsh (the macOS default shell)

## Uninstall

Remove the block between `# >>> latte-term >>>` and `# <<< latte-term <<<` in `~/.zshrc`, delete `~/.config/starship.toml`, and switch your Terminal profile back in Terminal → Settings → Profiles.
