# Mocha Dream Dotfiles

Catppuccin Mocha rice for Sway 1.12 on CachyOS (Arch) with NVIDIA RTX 5090.

## Stack

| Component | Choice |
|-----------|--------|
| Compositor | Sway 1.12-rc2 (wlroots 0.20, HDR, Vulkan renderer) |
| Bar | Ironbar (GTK4, Catppuccin Mocha "Midnight Dial") |
| Terminal | foot (95% opacity, Catppuccin Mocha) |
| Launcher | Wofi |
| Notifications | SwayNC |
| Lock | swaylock-effects |
| File Manager | Thunar (Catppuccin GTK theme) |
| Login | greetd (autologin, no greeter) |

## Fonts

| Context | Font |
|---------|------|
| UI / GTK | Lexend 12 |
| Terminal | AtkynsonMono Nerd Font 12 |
| Code editor | CommitMono Nerd Font 13 |
| Bar icons | MonaspiceNe Nerd Font (fallback) |

## Theme

- **Palette**: Catppuccin Mocha with lavender accent
- **GTK**: catppuccin-mocha-lavender-standard+default
- **Icons**: Papirus-Dark
- **Cursor**: capitaine-cursors
- **Bar**: "Midnight Dial" — OLED-black (#11111b), lavender clock, Pango colored modules

## Monitors

Matched by make/model (stable across GPU re-init):
- ASUS PA279CRV — 4K 60Hz, left
- MSI MPG272UX OLED — 4K 240Hz, right, HDR on, adaptive sync

## VIRTIO GPU Passthrough

Hooks at `hooks/qemu.d/win11/` handle:
- Stop Sway → unbind NVIDIA → vfio-pci → start VM
- Stop VM → rebind NVIDIA → restart Sway

## Packages

```bash
# Core
sudo pacman -S sway-rc foot greetd ironbar wofi swaync swaylock-effects swayidle swaybg autotiling grim slurp wl-clipboard cliphist xdg-desktop-portal-wlr thunar polkit-gnome

# Theme
sudo pacman -S adw-gtk-theme papirus-icon-theme catppuccin-gtk-theme-mocha

# Fonts
sudo pacman -S otf-monaspace otf-monaspace-nerd otf-atkinsonhyperlegiblemono-nerd otf-commit-mono-nerd otf-geist-mono-nerd lexend-fonts-git inter-font
```

## Install

```bash
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

## Wallpapers

- **OLED**: Custom SVG cat from catppuccin/catppuccin footer, recolored to lavender on true black
- **ASUS**: windows-error.jpg from harilvfs/wallpapers
