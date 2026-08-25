# niri-screenshot-satty

专为 [Niri](https://github.com/YaLTeR/niri) 定制的 Satty 构建版本与截图集成工具。

[English](README.md) | [中文说明](README_zh.md)

## 功能特性

- **选择窗口截图**：在裁切模式下点击任意平铺或浮动窗口，选区将自动吸附至该窗口边缘。接受Niri传来的参数
- **工具支持后修改**：在光标工具（`P`）模式下，已绘制的图形（矩形、椭圆、直线、箭头、文字、序号、模糊遮罩）支持选中、移动、缩放、旋转与删除（`Delete`/`Backspace`）。
- **工具栏修改**：
  - 顶部主工具栏居中显示。
  - 原Satty底栏二级样式栏（调色板、尺寸滑块、填充开关）置于主工具栏正下方，仅在选择绘图标注工具时自动展开，默认保持隐藏。
  - 矩形、椭圆、直线、箭头拥有独立按钮，支持通过鼠标右键直接切换填充与边框。
- **操作修改**：鼠标滚轮直接缩放画布（原来Satty的滚轮是上下滚动）；光标模式下按住鼠标左键或任意模式下按住鼠标中键拖拽平移画布。

![工具栏](assets/bar.png)

## 依赖项

- **合成器**：`niri`
- **截屏工具**：`grim`
- **剪贴板工具**：`wl-clipboard`
- **脚本运行时**：`python3`
- **构建依赖**：
  - Rust 与 Cargo
  - `gtk4`、`libadwaita-1`、`libglvnd`（OpenGL/epoxy 支持）、`fontconfig`

Arch安装依赖：

```bash
sudo pacman -S niri grim wl-clipboard python gtk4 libadwaita libglvnd fontconfig rust
```

## 安装

克隆本仓库并执行 `install.sh`：

```bash
git clone https://github.com/Counta/niri-screenshot-satty.git
cd niri-screenshot-satty
./install.sh
```

脚本将编译 `satty`，并将 `satty` 与 `screenshot-satty` 安装到 `~/.local/bin/`。

请确保 `~/.local/bin` 已加入系统的 `PATH` 环境变量中。

## 配置

### 1. Niri 配置（`~/.config/niri/config.kdl`）

添加窗口规则以避免窗口创建和缩放动画：

```kdl
window-rule {
    match app-id=r#"^org\.satty\.satty$"#
    open-floating true
    open-maximized true
    default-floating-position x=0 y=0
}
```

配置截图按键绑定：

```kdl
binds {
    Print hotkey-overlay-title="Screenshot & Annotate" { spawn "screenshot-satty"; }
    Super+Shift+S hotkey-overlay-title="Screenshot & Annotate" { spawn "screenshot-satty"; }
}
```

### 2.预置的 Satty 配置（`~/.config/satty/config.toml`）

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

## 操作与按键说明

| 模式 / 区域 | 操作 | 按键 / 鼠标 |
| :--- | :--- | :--- |
| **裁切模式（启动默认）** | 自动选择窗口 | 鼠标左键单击目标窗口 |
| | 自由选区 | 鼠标左键拖拽 |
| | 移动选区 |  `Shift`+方向键 |
| | 复制并退出 | `Enter` 或 `Ctrl+C` |
| **光标模式（`P`）** | 选中图形 | 鼠标左键单击目标图形 |
| | 移动图形 | 按住选中图形内部拖拽 |
| | 缩放图形 | 拖拽四周 8 个边角控制手柄 |
| | 旋转图形 | 拖拽顶部圆形旋转手柄 |
| | 微调位置 | `Shift`+ 方向键 |
| | 删除图形 | `Delete` 或 `Backspace` |
| | 平移画布 | 在空白区域按住鼠标左键拖拽，或使用鼠标中键拖拽 |
| **顶部工具栏** | 切换填充/描边 | 鼠标右键单击矩形、椭圆或箭头按钮 |
| | 切换圆头/方头端点 | 鼠标右键单击直线按钮 |
| **通用** | 缩放视图 | 鼠标滚轮 |
| | 平移视图 | 鼠标中键拖拽 |
| | 退出 | `Escape` |

## 开源协议

本项目基于 Mozilla Public License 2.0 (MPL-2.0) 协议开源，与上游 Satty 保持一致。
