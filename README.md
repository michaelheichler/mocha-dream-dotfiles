# Mocha Dream Dotfiles

```
                    /\_/\
                   ( o.o )    ~ mocha dream ~
                    > ^ <
                   /|   |\    sway 1.12 + catppuccin mocha
                  (_|   |_)   on cachyos with rtx 5090
                     " "
```

Catppuccin Mocha rice for Sway 1.12 on CachyOS (Arch) with NVIDIA RTX 5090.
Designed for ADD-friendly workflows: low visual noise, high readability fonts,
dopamine-saving pastels, minimal keybindings.

```
        /\_____/\
       /  o   o  \        "Midnight Dial" bar on OLED black.
      ( ==  ^  == )        Lavender cat wallpaper on true black.
       )  (---)  (         Lexend font — because your brain deserves it.
      (   )   (   )
     ( __ ) _ ( __ )
```

## Stack

| Component | Choice |
|-----------|--------|
| Compositor | Sway 1.12-rc2 (wlroots 0.20, HDR, Vulkan renderer) |
| Bar | Ironbar (GTK4, "Midnight Dial" theme) |
| Terminal | foot (95% opacity, Catppuccin Mocha) |
| Launcher | Wofi |
| Notifications | SwayNC |
| Lock | swaylock-effects |
| File Manager | Thunar (Catppuccin GTK theme, passwordless mount) |
| Login | greetd (autologin, no greeter) |
| Keyring | KWallet6 (standalone, no KDE desktop) |

## Fonts

| Context | Font | Why |
|---------|------|-----|
| UI / GTK | Lexend 12 | Scientifically designed to reduce visual stress |
| Terminal | AtkynsonMono Nerd Font 12 | Braille Institute — max readability mono |
| Code editor | CommitMono Nerd Font 13 | Neutral, clean, designed for code |
| Bar icons | MonaspiceNe Nerd Font | Nerd Font glyphs fallback |

## Theme

```
  Catppuccin Mocha — Lavender Accent

  base       #1e1e2e  ████  background
  mantle     #181825  ████  bar/sidebar
  crust      #11111b  ████  ironbar (OLED black)
  surface0   #313244  ████  borders
  lavender   #cba6f7  ████  accent / clock / cat
  teal       #94e2d5  ████  cpu
  green      #a6e3a1  ████  volume
  pink       #f5c2e7  ████  memory
  blue       #89b4fa  ████  network
  peach      #fab387  ████  disk
```

- **GTK**: catppuccin-mocha-lavender-standard+default
- **Icons**: Papirus-Dark
- **Cursor**: capitaine-cursors 24px
- **Bar**: "Midnight Dial" — #11111b base, Pango-colored modules

## Keybindings (ADD-friendly: few to memorize)

```
  /\_/\
 ( ^.^ )  PRIMARY (5 keys):
  > ~ <
  |   |   Mod+Return    terminal
  *   *   Mod+Space     launcher
          Mod+Q         close
          Mod+F         fullscreen
          Mod+E         file manager

          WINDOWS:
          Mod+Arrows         focus
          Mod+Shift+Arrows   move
          Mod+Ctrl+Arrows    resize
          Mod+Shift+Space    toggle float

          WORKSPACES:
          Mod+1-5            switch
          Mod+Shift+1-5      move window

          EXTRAS:
          Mod+C              clipboard history
          Mod+L              lock screen
          Mod+N              notifications
          Print              screenshot
```

## Monitors

Matched by make/model (stable across GPU re-init / VIRTIO passthrough):

| Position | Monitor | Resolution | Features |
|----------|---------|-----------|----------|
| Left | ASUS PA279CRV | 4K 60Hz | 10-bit color |
| Right | MSI MPG272UX OLED | 4K 240Hz | HDR, adaptive sync, 10-bit |

## Wallpapers

### OLED: Catppuccin Cat (custom rendered)

```
                          .
                         / \
                        / _ \
                   /\  | / \ |  /\
                  /  \_|/   \|_/  \
                 |    /       \    |
                 |   | ○     ○ |   |      Lavender (#cba6f7) on
                 |   |    ^    |   |      true OLED black (#000000)
                  \   \  ===  /   /
                   \   \_____/   /        Rendered from official
                    \___________/         catppuccin SVG footer
```

Original SVG from [catppuccin/catppuccin](https://github.com/catppuccin/catppuccin) footer.
Recolored from dark gray to lavender `#cba6f7`, composited onto 3840x2160 true black canvas.

```bash
# How the wallpaper was made:
curl -o /tmp/cat.svg 'https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/footers/gray0_ctp_on_line.svg'
sed -i 's/rgb(110, 108, 126)/#cba6f7/g; s/rgb(47, 44, 62)/#cdd6f4/g' /tmp/cat.svg
rsvg-convert -w 2400 /tmp/cat.svg -o /tmp/cat.png
magick -size 3840x2160 xc:black /tmp/cat.png -gravity south -geometry +0+400 -composite wallpaper-qoled.png
```

### ASUS: windows-error.jpg

From [harilvfs/wallpapers](https://github.com/harilvfs/wallpapers) — because humor.

## VIRTIO GPU Passthrough

Hooks handle RTX 5090 passthrough to win11 VM:
- **Start VM**: Stop Sway → kill nvidia-persistenced → unbind NVIDIA → vfio-pci → APU takeover → restart Sway on HDMI
- **Stop VM**: Unbind vfio → rebind NVIDIA → restart Sway on DP

See [MIGRATION.md](MIGRATION.md) for the nvidia-persistenced gotcha.

## Packages

```bash
# Core
sudo pacman -S sway foot greetd ironbar wofi swaync swaylock-effects \
  swayidle swaybg autotiling grim slurp wl-clipboard cliphist \
  xdg-desktop-portal-wlr thunar polkit-gnome qt5ct qt6ct

# Theme
sudo pacman -S adw-gtk-theme papirus-icon-theme
paru -S catppuccin-gtk-theme-mocha

# Fonts
sudo pacman -S otf-atkinsonhyperlegiblemono-nerd otf-commit-mono-nerd \
  otf-geist-mono-nerd otf-monaspace otf-monaspace-nerd inter-font
paru -S lexend-fonts-git
```

## Install

```bash
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

## Credits

```
    /\___/\
   ( =^.^= )  Special thanks to:
    )     (
   (  ---  )   Catppuccin team — catppuccin.com
    |     |    Sway / wlroots devs
    |     |    Ironbar (JakeStanger)
   (___|___)   Lexend (Bonnie Shaver-Troup)
               Atkinson Hyperlegible (Braille Institute)
               CachyOS community
               harilvfs/wallpapers
```

---

*Made with lavender-colored love, SSH sessions, and an unreasonable amount of font research.*
