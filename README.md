# 铁山坤 Codex 桌宠

语言：中文 | [English](README.en.md)

这是一个用于 OpenAI Codex 桌面版的非官方社区桌宠。桌宠名称是 `TieShan Kun`，打包格式遵循 Codex 自定义桌宠目录结构。

```text
pets/tieshan-kun/
  pet.json
  spritesheet.webp
```

![TieShan Kun contact sheet](docs/contact-sheet.png)

## 桌宠信息

| 字段 | 值 |
| --- | --- |
| Pet ID | `tieshan-kun` |
| 显示名称 | `TieShan Kun` |
| 图集 | 带透明通道的 `1536 x 1872` WebP |
| 单帧尺寸 | `192 x 208` |
| 图集网格 | `8 x 9` |
| 校验结果 | `docs/validate.json` |

## Windows 安装

克隆仓库后，在仓库根目录运行：

```powershell
.\install.ps1
```

也可以手动复制：

```powershell
$petDir = Join-Path $env:USERPROFILE ".codex\pets\tieshan-kun"
New-Item -ItemType Directory -Force -Path $petDir | Out-Null
Copy-Item .\pets\tieshan-kun\pet.json $petDir -Force
Copy-Item .\pets\tieshan-kun\spritesheet.webp $petDir -Force
```

然后重启 Codex，在 `/pet` 或 Codex 外观设置里选择这个桌宠。

## macOS 或 Linux 安装

```bash
mkdir -p ~/.codex/pets/tieshan-kun
cp pets/tieshan-kun/pet.json ~/.codex/pets/tieshan-kun/
cp pets/tieshan-kun/spritesheet.webp ~/.codex/pets/tieshan-kun/
```

然后重启 Codex，在 `/pet` 或 Codex 外观设置里选择这个桌宠。

## 文件说明

- `pets/tieshan-kun/pet.json`：Codex 桌宠元数据。
- `pets/tieshan-kun/spritesheet.webp`：最终透明动画图集。
- `docs/contact-sheet.png`：所有动画行的视觉检查图。
- `docs/validate.json`：图集校验输出。
- `install.ps1`：Windows 安装脚本。

## 说明

这是一个非官方社区作品，不隶属于 OpenAI、Codex、相关节目或任何被引用的公众人物。相关名称和商标归各自权利方所有。

## 致谢

感谢 [LinuxDo community](https://linux.do/) 中相关讨论和反馈对 Codex 桌宠分享方式的启发。

## 许可证

本仓库使用 MIT License 发布，详见 `LICENSE`。
