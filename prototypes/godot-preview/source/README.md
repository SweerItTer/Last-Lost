# Relay / 余件 · Godot 原型档案

这是 Last Lost 在 2026 年 12 月 20 日制作的历史候选版，保留原工作名、玩法和当时的文本。**包含历史剧情、分支及谜题答案，正作剧情另行确定。**

## 打开项目

使用 [Godot 4.5.1 标准版](https://godotengine.org/download/archive/4.5.1-stable/) 导入 [Relay/project.godot](Relay/project.godot)，按 F5 运行。入口为 [main.tscn](Relay/main.tscn)。请保留与 Relay 同级的 [skins](skins/) 目录，示例外观从这里加载。

也可在本目录执行以下命令。将 `godot` 换成本机的 4.5.1 可执行文件名。

```sh
godot --headless --path "$PWD/Relay" --import
godot --path "$PWD/Relay"
```

运行不需要 Python 或导出模板。原 [Windows 导出预设](Relay/export_presets.cfg) 引用了开发环境的自定义模板，仓库没有附带这些文件。重新导出时请在副本中安装匹配版本的模板并调整路径。没有预设 Linux 导出包。

## 复核

[SHA256SUMS](SHA256SUMS) 记录从原工程选取的 104 个文件。首次导入前可在本目录执行 `sha256sum -c SHA256SUMS`。导入后可运行两项原有测试。

```sh
godot --headless --path "$PWD/Relay" --script "$PWD/docs/tests/checkcampaign.gd"
godot --headless --path "$PWD/Relay" --script "$PWD/docs/tests/check_puzzle.gd"
```

在 Linux 上使用 Godot 4.5.1 对干净副本执行导入和上述检查。流程脚本覆盖 64 种情形、44 个节点，共 30,112 项检查。谜题脚本检查 23 个谜题及一组音效波形。自动测试无法说明真人通关时长或体验。

[其余测试脚本](docs/tests/) 保留了原开发环境的路径约定。play.gd 会向引擎可执行文件所在目录写入截图，master.gd 和 ogg_check.gd 会向相对的 work 目录写出音频。请在隔离的可写副本中运行，避免覆盖已有输出。

## 素材与来源

- [paint.py](Source/paint.py) 和 [skins.py](Source/skins.py) 使用 Pillow，从空白画布按坐标和调色板绘制图块、人物和皮肤。使用 Pillow 13.0.0 在空目录复核，31 张 PNG 的尺寸及 RGBA 像素一致，编码字节有差异。这里保留原始 PNG。
- [jobs.py](Source/jobs.py) 将[历史委托表](Source/委托源表.txt)编译成 [jobs.gd](Relay/jobs.gd)。重新生成的文本在统一换行符后与原件一致。以上脚本会覆盖产物，请仅在副本运行。
- 游戏使用 [Not Jam Music Pack](https://not-jam.itch.io/not-jam-music-pack) 的三首循环曲，作者标注 [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/)。三首均与原包中的 Ogg 文件逐字节一致，见[曲名映射和校验值](docs/audio_credits.md)。短音效由 [tones.gd](Relay/tones.gd) 和 [echoes.gd](Relay/echoes.gd) 合成。
- [Godot 引擎与其第三方组件的许可声明](Godot-LICENSE.txt) 只适用于对应组件。本档案没有为项目源码或美术另行授予开源许可。

本目录只收录本版源工程及配套资料。旧版实验、未使用的素材包、可执行文件、缓存、测试日志和私有文稿未收录。
