<div align="center">

# 🏔️ dotfiles

**My Arch Linux desktop: scrolling windows, Gruvbox and a terminal full of toys.**

[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org)
[![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)](https://hypr.land)
[![Neovim](https://img.shields.io/badge/LazyVim-57A143?style=for-the-badge&logo=neovim&logoColor=white)](https://www.lazyvim.org)
[![Gruvbox](https://img.shields.io/badge/Gruvbox-Dark-D79921?style=for-the-badge&labelColor=282828)](https://github.com/morhetz/gruvbox)

![Repo size](https://img.shields.io/github/repo-size/Juanocracy/dotfiles?style=flat-square&color=458588)
![Stars](https://img.shields.io/github/stars/Juanocracy/dotfiles?style=flat-square&color=D79921)

[Setup](#-setup) · [Install](#-install) · [Keybinds](#%EF%B8%8F-keybinds) · [Structure](#%EF%B8%8F-structure)

<!-- Save a screenshot at .github/assets/desktop.png and remove these comment marks:
<img src=".github/assets/desktop.png" alt="Desktop screenshot" width="900">
-->

</div>

## ✨ Setup

| | |
| --- | --- |
| **Compositor** | [Hyprland](https://hypr.land) in Lua, with the scrolling layout |
| **Shell** | [Dux Modular Shell](https://duxlabs.dev): bar, launcher, power menu and lock screen |
| **Terminal** | [kitty](https://sw.kovidgoyal.net/kitty/) + [Zellij](https://zellij.dev) |
| **Prompt** | zsh + [Oh My Zsh](https://ohmyz.sh) + [Starship](https://starship.rs) |
| **Editor** | Neovim with [LazyVim](https://www.lazyvim.org) |
| **Files** | [Luciole](https://github.com/noctalia-dev/luciole) |
| **Git** | [lazygit](https://github.com/jesseduffield/lazygit) |
| **Theme** | Gruvbox Dark in the terminal, Arc Dark for GTK apps |
| **Icons and cursor** | Candy Icons, Bibata Modern Classic |
| **Fonts** | SF Pro Text for the interface, JetBrainsMono Nerd Font for code |

### Workspaces

Everything opens in its place at login:

| Workspace | Apps |
| :---: | --- |
| **1** | Zen Browser |
| **2** | kitty with Zellij, lazygit and my Obsidian notes in Neovim |
| **3** | Discord and Steam |
| **4** | btop, cava, lavat, cmatrix and pipes.sh, because why not |
| **Special** | Notion and YouTube Music |

## 🚀 Install

> [!WARNING]
> These are my personal settings, including my Git identity in `.gitconfig`. Read the files before using them on your machine.

You need a working Arch install with internet access and `git`.

**1. Get the dotfiles.** This repo lives directly in `$HOME`, so it is not a regular clone:

```bash
cd ~
mv .bashrc .bashrc.bak
git init -b main
git remote add origin https://github.com/Juanocracy/dotfiles.git
git fetch origin
git checkout main
```

> [!NOTE]
> If another file already exists, Git stops instead of overwriting it. Move that file somewhere else and run the last command again.

**2. Check what is missing.** This doesn't change anything:

```bash
~/.config/installPackagesArch.sh --check
```

**3. Install everything and reboot:**

```bash
~/.config/installPackagesArch.sh
```

> [!TIP]
> The script is safe to run again. It skips what is already installed, keeps going if a package fails, and lists the failures at the end.

<details>
<summary><b>What the script does</b></summary>

<br>

```mermaid
flowchart LR
    A[Update system] --> B[Install yay]
    B --> C[Install packages by group]
    C --> D[Set up zsh and Neovim]
    D --> E[Enable services]
    E --> F[Show summary]
```

- **Packages:** drivers, system, desktop, fonts, terminal, development, apps, media, games and LaTeX
- **Services:** NetworkManager, Bluetooth, Docker, TLP and Ly

Every package has a short comment in Spanish. To stop using one, put a `#` in front of it. To skip a whole group, remove its name from `grupos`.

</details>

## ⌨️ Keybinds

<kbd>Super</kbd> is the main key. These are the ones I use the most:

| Keys | Action |
| --- | --- |
| <kbd>Super</kbd> + <kbd>Enter</kbd> | Terminal |
| <kbd>Super</kbd> + <kbd>M</kbd> | App launcher |
| <kbd>Super</kbd> + <kbd>E</kbd> | File manager |
| <kbd>Super</kbd> + <kbd>Q</kbd> | Close window |
| <kbd>Super</kbd> + <kbd>Esc</kbd> | Lock screen |
| <kbd>Super</kbd> + <kbd>U</kbd> | Power menu |
| <kbd>Super</kbd> + <kbd>Space</kbd> | Switch between US International and Colemak |

<details>
<summary><b>Windows and columns</b></summary>

<br>

| Keys | Action |
| --- | --- |
| <kbd>Super</kbd> + <kbd>K</kbd> / <kbd>L</kbd> | Focus left / right [^keys] |
| <kbd>Super</kbd> + <kbd>J</kbd> / <kbd>;</kbd> | Focus up / down [^keys] |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>K</kbd> / <kbd>L</kbd> | Swap column left / right [^keys] |
| <kbd>Super</kbd> + <kbd>V</kbd> | Toggle floating |
| <kbd>Super</kbd> + <kbd>W</kbd> | Fullscreen |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>I</kbd> | Fit the active column [^keys] |
| <kbd>Super</kbd> + <kbd>Alt</kbd> + <kbd>O</kbd> | Fit all columns [^keys] |
| <kbd>Super</kbd> + drag | Move window (left button) or resize it (right button) |

</details>

<details>
<summary><b>Workspaces</b></summary>

<br>

| Keys | Action |
| --- | --- |
| <kbd>Super</kbd> + <kbd>1</kbd> … <kbd>0</kbd> | Go to workspace 1 to 10 |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>1</kbd> … <kbd>0</kbd> | Move window to workspace 1 to 10 |
| <kbd>Super</kbd> + <kbd>I</kbd> / <kbd>O</kbd> | Previous / next workspace [^keys] |
| <kbd>Super</kbd> + <kbd>F</kbd> | Show or hide the special workspace |
| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>F</kbd> | Move window to the special workspace |
| Three-finger swipe | Switch workspace |

</details>

<details>
<summary><b>Screenshots and more</b></summary>

<br>

| Keys | Action |
| --- | --- |
| <kbd>Print</kbd> | Whole screen |
| <kbd>Shift</kbd> + <kbd>Print</kbd> | Select an area |
| <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>Print</kbd> | One window |
| <kbd>Alt</kbd> + <kbd>Print</kbd> | Whole screen, only to the clipboard |
| <kbd>Super</kbd> + <kbd>Z</kbd> | Emoji picker |

</details>

[^keys]: These use the physical position of the key on a QWERTY keyboard, so they stay in the same place when I switch to Colemak.

## 🗂️ Structure

```text
~
├── .config
│   ├── hypr
│   │   ├── hyprland.lua           # Entry point
│   │   └── config/                # Binds, layout, window rules, autostart...
│   ├── dms/                       # Dux Modular Shell
│   ├── kitty/                     # Terminal and startup tabs
│   ├── lazygit/
│   ├── luciole/
│   ├── nvim/                      # LazyVim and my plugins
│   ├── wallpapers/
│   ├── zellij/                    # Config and the workspace 4 layout
│   ├── installPackagesArch.sh     # Packages and services
│   └── starship.toml
├── .zshrc
└── test.sh                        # Steam launcher with gamescope
```

## 📝 Commits

This repo follows [Conventional Commits](https://www.conventionalcommits.org):

```text
feat(hypr): add focus keybinds
fix(zellij): disable session serialization
```

---

<div align="center">

Made by [Juanocracy](https://github.com/Juanocracy) in Colombia 🇨🇴

</div>
