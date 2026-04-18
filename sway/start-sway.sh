#!/bin/bash

# === NVIDIA ===
export WLR_NO_HARDWARE_CURSORS=1
export WLR_RENDERER=vulkan
export GBM_BACKEND=nvidia-drm
export __GLX_VENDOR_LIBRARY_NAME=nvidia

# === Wayland session ===
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway

# === Firefox: native Wayland ===
export MOZ_ENABLE_WAYLAND=1
export MOZ_DBUS_REMOTE=1

# === Electron apps (Code, Signal, Discord, etc): native Wayland ===
export ELECTRON_OZONE_PLATFORM_HINT=wayland

# === Qt apps: native Wayland ===
export QT_QPA_PLATFORM="wayland;xcb"
export QT_QPA_PLATFORMTHEME=qt6ct
export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
export QT_AUTO_SCREEN_SCALE_FACTOR=1

# === GTK apps: prefer Wayland ===
export GDK_BACKEND="wayland,x11"
export CLUTTER_BACKEND=wayland

# === SDL apps (games, media): prefer Wayland ===
export SDL_VIDEODRIVER="wayland,x11"

# === Java apps (JetBrains, etc) ===
export _JAVA_AWT_WM_NONREPARENTING=1

# === Cursor ===
export XCURSOR_SIZE=24
export XCURSOR_THEME=capitaine-cursors

exec sway --unsupported-gpu
