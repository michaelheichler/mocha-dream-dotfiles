# KDE Plasma → Sway Migration Guide

Step-by-step for CachyOS/Arch with NVIDIA GPU.

## 1. KDE Removal (Safe)

```bash
# Backup package list first
pacman -Qqe > ~/kde-removal-backup-pkglist.txt

# Mark non-KDE packages as explicit (prevents accidental removal)
sudo pacman -D --asexplicit xorg-xwayland xdg-desktop-portal-gtk capitaine-cursors \
  opencv blas cblas lapack onetbb ripgrep-all socat wayland-utils hwloc clinfo

# Remove plasma group + KDE apps + CachyOS KDE themes
sudo pacman -Rns $(pacman -Qqg plasma) ark dolphin ffmpegthumbs filelight gwenview \
  kate kcalc kdeconnect kdegraphics-mobipocket kdegraphics-thumbnailers kdialog \
  kio-admin kio-extras konsole kwalletmanager partitionmanager \
  signon-kwallet-extension kaccounts-integration cachyos-kde-settings \
  cachyos-emerald-kde-theme-git cachyos-iridescent-kde cachyos-nord-kde-theme-git

# Clean orphans (run twice)
sudo pacman -Rns $(pacman -Qqdt)
sudo pacman -Rns $(pacman -Qqdt)

# Verify Firefox survived
firefox --version
```

## 2. GTK Breeze Cleanup

KDE leaves Breeze CSS in GTK configs. This breaks GTK4 apps (including Ironbar).

```bash
# Fix gtk-3.0
rm -f ~/.config/gtk-3.0/colors.css
rm -f ~/.config/gtk-3.0/window_decorations.css
# Replace settings.ini — remove Breeze references

# Fix gtk-4.0 (CRITICAL — Ironbar CSS won't load if this has @import errors)
rm -f ~/.config/gtk-4.0/colors.css
rm -f ~/.config/gtk-4.0/window_decorations.css
echo '/* empty */' > ~/.config/gtk-4.0/gtk.css
```

## 3. KWallet on Sway (without KDE Desktop)

KWallet works standalone — just needs the daemon.

```bash
# Autostart in sway config
exec kwalletd6

# It provides org.freedesktop.secrets D-Bus interface
# Electron apps use --password-store=kwallet6 flag
```

**DO NOT install gnome-keyring alongside kwallet** — it hijacks the D-Bus secrets bus and breaks Signal/Code credentials.

Electron flag files (`~/.config/<app>-flags.conf`):
```
--password-store=kwallet6
```

## 4. NVIDIA + Sway

### start-sway.sh environment
```bash
export WLR_NO_HARDWARE_CURSORS=1    # Software cursors (NVIDIA mandatory)
export WLR_RENDERER=vulkan           # Vulkan renderer (needed for HDR)
export GBM_BACKEND=nvidia-drm
export __GLX_VENDOR_LIBRARY_NAME=nvidia
```

### Launch flag
```bash
sway --unsupported-gpu
```

### VIRTIO GPU passthrough hooks
Must kill `nvidia-persistenced` before unloading nvidia modules:
```bash
systemctl stop nvidia-persistenced.service
killall -9 nvidia-persistenced
# THEN modprobe -r nvidia_drm nvidia_modeset nvidia_uvm nvidia
```

## 5. Monitor Configuration

NVIDIA assigns different DP port numbers after GPU re-init (VM passthrough, reboot).
**Always use make/model/serial** instead of DP-1/DP-2:

```
output "ASUSTek COMPUTER INC PA279CRV S5LMSB007676" { ... }
output "Microstep MPG272UX OLED 0x01010101" { ... }
```

## 6. Font Rendering on HiDPI + OLED

### fontconfig (~/.config/fontconfig/fonts.conf)
```xml
<!-- Grayscale AA for OLED (no subpixel grid) -->
<edit name="rgba" mode="assign"><const>none</const></edit>

<!-- Full hinting for sharp edges -->
<edit name="hinting" mode="assign"><bool>true</bool></edit>
<edit name="hintstyle" mode="assign"><const>hintslight</const></edit>

<!-- Disable embedded bitmaps -->
<edit name="embeddedbitmap" mode="assign"><bool>false</bool></edit>
```

Key points:
- **OLED = no subpixel rendering** (`rgba=none`). Subpixel causes color fringing on OLED.
- **`hintslight`** = best balance of sharpness and smoothness on HiDPI.
- **`embeddedbitmap=false`** = forces scalable rendering, prevents bitmap fallback.

### foot terminal
```ini
dpi-aware=yes    # Render at native 4K, not compositor-upscaled
```
`dpi-aware=no` = blurry text (compositor upscales low-res glyphs).

## 7. Wayland-Native Apps

Set in `start-sway.sh` to avoid XWayland:

```bash
# Firefox
export MOZ_ENABLE_WAYLAND=1

# All Electron apps (Code, Signal, Discord)
export ELECTRON_OZONE_PLATFORM_HINT=wayland

# Qt apps
export QT_QPA_PLATFORM="wayland;xcb"

# GTK apps
export GDK_BACKEND="wayland,x11"

# SDL (games)
export SDL_VIDEODRIVER="wayland,x11"

# Java (JetBrains)
export _JAVA_AWT_WM_NONREPARENTING=1
```

Per-app Electron flags (`~/.config/<app>-flags.conf`):
```
--ozone-platform-hint=auto
--enable-features=WaylandWindowDecorations
--password-store=kwallet6
```

## 8. Clipboard

Wayland clipboard is focus-dependent. Install:
```bash
pacman -S wl-clipboard cliphist
```

Sway config:
```
exec wl-paste --type text --watch cliphist store
exec wl-paste --type image --watch cliphist store
bindsym $mod+c exec cliphist list | wofi -S dmenu | cliphist decode | wl-copy
```

## 9. Thunar Passwordless Mount

```bash
# /etc/polkit-1/rules.d/10-udisks2-mount.rules
polkit.addRule(function(action, subject) {
    if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
         action.id == "org.freedesktop.udisks2.filesystem-mount") &&
        subject.isInGroup("storage")) {
        return polkit.Result.YES;
    }
});
```

User must be in `storage` group: `sudo usermod -aG storage $USER`

## 10. ZSH SSH Double-Keystroke Fix

Add to line 1 of `~/.zshrc` (before p10k instant prompt):
```zsh
if [[ -n "$SSH_TTY" ]]; then
    infocmp "$TERM" &>/dev/null || export TERM=xterm-256color
fi
```

Root cause: SSH client sends TERM value (e.g., `xterm-kitty`) that remote system lacks terminfo for. ZSH can't calculate terminal width = garbled display.

## 11. Ironbar CSS Not Loading

If Ironbar ignores your `style.css`:
1. Check `~/.config/gtk-4.0/gtk.css` — any `@import` of missing files kills ALL GTK4 CSS
2. No unicode in CSS comments (GTK4 parser chokes on non-ASCII)
3. Use `ironbar inspect` to check if CSS section is empty
4. Use Pango markup in `config.toml` format strings for reliable colors:
   ```toml
   format = "<span color='#cba6f7'>text</span>"
   ```

## 12. greetd Autologin

```toml
# /etc/greetd/config.toml
[terminal]
vt = 1

[default_session]
command = "/home/USER/.config/sway/start-sway.sh"
user = "USER"
```
