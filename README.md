# niri-screenshot-satty

A customized Satty build and screenshot integration for [Niri](https://github.com/YaLTeR/niri).

[English](README.md) | [中文说明](README_zh.md)

## Features

- **Window Selection Snapping**: In crop mode, clicking any tiled or floating window snaps the selection to its boundary. Accepts geometry parameters from Niri.
- **Post-Drawing Transformations**: In Pointer mode (`P`), drawn objects (Rectangle, Ellipse, Line, Arrow, Text, Marker, Blur) support selection, translation, scaling, rotation, and deletion (`Delete`/`Backspace`).
- **Toolbar Adjustments**:
  - Main tools toolbar centered at the top.
  - Secondary style panel (palette, size slider, fill toggle) placed directly below the main toolbar, revealed only when an annotation tool is selected, and hidden by default.
  - Standalone buttons for Rectangle, Ellipse, Line, and Arrow with right-click toggles for fill and stroke/caps.
- **Interaction Adjustments**: Mouse scroll wheel directly zooms the canvas (default Satty scrolls vertically); left-drag in Pointer mode or middle-click drag in any mode pans the canvas.

![Toolbar](assets/bar.png)

## Dependencies

- **Compositor**: `niri`
- **Screen capture**: `grim`
- **Clipboard**: `wl-clipboard`
- **Runtime**: `python3`
- **Build dependencies**:
  - Rust & Cargo
  - `gtk4`, `libadwaita-1`, `libglvnd` (OpenGL/epoxy support), `fontconfig`

Install dependencies on Arch Linux:

```bash
sudo pacman -S niri grim wl-clipboard python gtk4 libadwaita libglvnd fontconfig rust
```

## Installation

Clone the repository and run `install.sh`:

```bash
git clone https://github.com/Counta/niri-screenshot-satty.git
cd niri-screenshot-satty
./install.sh
```

The script compiles `satty` and installs both `satty` and `screenshot-satty` to `~/.local/bin/`.

Ensure `~/.local/bin` is in your system's `PATH`.

## Configuration

### 1. Niri Configuration (`~/.config/niri/config.kdl`)

Add the window rule to avoid window creation and scaling animations:

```kdl
window-rule {
    match app-id=r#"^org\.satty\.satty$"#
    open-floating true
    open-maximized true
    default-floating-position x=0 y=0
}
```

Bind screenshot hotkeys:

```kdl
binds {
    Print hotkey-overlay-title="Screenshot & Annotate" { spawn "screenshot-satty"; }
    Super+Shift+S hotkey-overlay-title="Screenshot & Annotate" { spawn "screenshot-satty"; }
}
```

### 2. Preset Satty Configuration (`~/.config/satty/config.toml`)

```toml
[general]
fullscreen = "current-screen"
early-exit = ["copy", "save"]
initial-tool = "crop"
copy-command = "wl-copy"
annotation-size-factor = 1
save-after-copy = false
default-hide-toolbars = false
actions-on-enter = ["save-to-clipboard"]
actions-on-escape = ["exit"]
app-id = "org.satty.satty"
zoom-factor = 1.1
no-window-decoration = true
```

## Keybindings & Controls

| Context | Action | Key / Mouse |
| :--- | :--- | :--- |
| **Crop Mode (Initial)** | Auto-select window | Left Click on target window |
| | Custom region | Left Drag |
| | Move selection | `Shift` + Arrow keys |
| | Confirm & Copy | `Enter` or `Ctrl+C` |
| **Pointer Mode (`P`)** | Select object | Left Click on shape |
| | Move object | Left Drag inside selected shape |
| | Scale object | Left Drag on 8 corner/edge handles |
| | Rotate object | Left Drag on top rotation handle |
| | Nudge object | `Shift` + Arrow keys |
| | Delete object | `Delete` or `Backspace` |
| | Pan canvas | Left Drag on empty space or Middle Drag |
| **Top Toolbar** | Toggle Fill/Stroke | Right Click on Rectangle, Ellipse, or Arrow |
| | Toggle Round/Square Caps | Right Click on Line |
| **General** | Zoom view | Mouse Scroll Wheel |
| | Pan view | Middle Mouse Drag |
| | Exit | `Escape` |

## License

This project is licensed under the Mozilla Public License 2.0 (MPL-2.0), consistent with upstream Satty.
