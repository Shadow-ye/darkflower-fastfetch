# Darkflower Fastfetch

把一张暗色花朵图片转成 24-bit 彩色字符画，作为 fastfetch 的默认 logo。

当前版本：**V2**

![Darkflower Fastfetch preview](darkflower-preview.svg)

## V2 更新

- 新增 Emoji 图标与 `│` 分隔线，按显示宽度补齐所有项目标题
- 内存、交换、磁盘、电量等比例条改为细线风格 `[━━━━━━──────]`，按占用率显示薄荷绿、琥珀或珊瑚红
- OS 信息追加 `Tethys System`
- 保留完整项目标题，磁盘拆分为 `/`、`/mnt/c`、`/mnt/d`

## 特点

- 76 列采样，使用极简字符集 ` .:+*#@`
- 保留原图 RGB 颜色，通过 ANSI truecolor 显示
- 裁掉图片上下黑边后，顶部预留 1 行空行，最终字符区域为 **59 × 24**
- 属性键名与标题使用 `light_blue`
- 配置包含常用系统信息模块，适用于 Ubuntu / WSL

## 环境要求

- fastfetch 2.x
- 支持 24-bit 真彩色的终端，例如 Windows Terminal、GNOME Terminal、Kitty
- Linux 或 WSL；macOS 也可以使用，但部分模块可能显示为空

## 安装

```bash
git clone https://github.com/Shadow-ye/darkflower-fastfetch.git
cd darkflower-fastfetch
chmod +x install.sh
./install.sh
```

安装脚本会把文件写入 `~/.config/fastfetch/`。如果已经存在 `config.jsonc`，会先自动备份，再覆盖。

安装完成后运行：

```bash
fastfetch
```

## 手动安装

```bash
mkdir -p ~/.config/fastfetch
cp darkflower-fastfetch.logo ~/.config/fastfetch/
cp config.jsonc ~/.config/fastfetch/config.jsonc
```

## 自定义

- 想调整 logo 与右侧信息的间距，修改 `config.jsonc` 中的 `logo.padding.right`。
- 想改变属性文字颜色，修改 `display.color.keys`、`display.color.title` 和 `display.color.separator`。
- 想调整比例条样式，修改 `display.bar` 和 `display.percent`。
- 想修改图标或对齐宽度，编辑各模块的 `key`，并按显示宽度用空格补齐。
- 系统信息模块在 `modules` 数组中按顺序排列，可以自行增删。
- logo 文件包含 ANSI 转义序列，因此必须使用 `"type": "file-raw"`，不能改成 `"file"`。

## 卸载

```bash
rm ~/.config/fastfetch/darkflower-fastfetch.logo
rm ~/.config/fastfetch/config.jsonc
```

如果安装时生成了备份，可以从 `~/.config/fastfetch/config.jsonc.backup.*` 恢复原来的配置。

## License

[MIT](LICENSE)
