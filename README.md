# niri-screenshot-satty

A customized Satty build and screenshot integration for the [Niri](https://github.com/YaLTeR/niri) scrollable tiling Wayland compositor.

## Features

- **Window Selection Snapping**: Queries Niri IPC to calculate window coordinates across scrolling columns and floating windows on the active workspace. Clicking a window in crop mode snaps the selection to its boundary.
- **PPM Image Pipeline**: Captures screen contents using uncompressed PPM output via `grim` to reduce compression overhead during capture.
- **Vector Transformations**: In Pointer mode (`P`), drawn objects (Rectangle, Ellipse, Line, Arrow, Text, Marker, Blur) support selection, translation, scaling via 8 handles, $360^\circ$ rotation, and deletion (`Delete`/`Backspace`).
- **Contextual Toolbars**:
  - Main tools toolbar centered at the top.
  - Secondary style panel (color palette, size slider, fill/stroke options) positioned directly beneath the main toolbar and revealed only when an annotation tool is selected.
  - Standalone buttons for Rectangle, Ellipse, Line, and Arrow with right-click toggles for fill and cap styles. Tool icons update to reflect current fill/stroke state.
- **Viewport Fitting**: Initial view scales the screenshot to fit within the available canvas area while reserving clearance for top toolbars.
- **Direct Canvas Zoom & Pan**: Scroll wheel zooms directly without modifier keys. Left-drag in Pointer mode or middle-click drag in any mode pans the canvas.

## Dependencies

- **Compositor**: `niri`
- **Screen capture**: `grim`
- **Clipboard**: `wl-clipboard`
- **Runtime**: `python3`
- **Build dependencies**:
  - Rust & Cargo (edition 2024 / recent stable)
  - `gtk4`, `libadwaita-1`, `libglvnd` (epoxy/OpenGL), `fontconfig`

On Arch Linux:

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

This compiles `satty` in release mode and copies both `satty` and `screenshot-satty` to `~/.local/bin/`.

Ensure `~/.local/bin` is in your `PATH`.

## Configuration

### 1. Niri Configuration (`~/.config/niri/config.kdl`)

Add the window rule to eliminate window opening animations:

```kdl
window-rule {
    match app-id=r#"^org\.satty\.satty$"#
    open-floating true
    open-maximized true
    default-floating-position x=0 y=0
}
```

Bind your screenshot keys to `screenshot-satty`:

```kdl
binds {
    Print hotkey-overlay-title="Screenshot & Annotate" { spawn "screenshot-satty"; }
    Super+Shift+S hotkey-overlay-title="Screenshot & Annotate" { spawn "screenshot-satty"; }
}
```

### 2. Satty Configuration (`~/.config/satty/config.toml`)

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
| **Crop (Initial)** | Snap to window | Left Click on target window |
| | Custom region | Left Drag |
| | Move selection | Arrow keys (`Shift` for 10px step) |
| | Confirm & Copy | `Enter` or `Ctrl+C` |
| **Pointer Mode (`P`)** | Select object | Left Click on shape |
| | Move object | Left Drag inside selected shape |
| | Scale object | Left Drag on corner/edge handles |
| | Rotate object | Left Drag on top rotation handle |
| | Nudge object | Arrow keys |
| | Delete object | `Delete` / `Backspace` |
| | Pan canvas | Left Drag on empty space or Middle Drag |
| **Top Toolbar** | Toggle Fill/Stroke | Right Click on Rectangle, Ellipse, or Arrow |
| | Toggle Round Caps | Right Click on Line |
| **General** | Zoom | Mouse Scroll Wheel |
| | Pan | Middle Mouse Drag |
| | Exit | `Escape` |

## License

This project is licensed under the Mozilla Public License 2.0 (MPL-2.0), consistent with upstream Satty.
