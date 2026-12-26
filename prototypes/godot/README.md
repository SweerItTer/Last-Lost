# LastLost · 六章原型

## 运行与 Windows 导出

使用 Godot 4.5.1 stable 标准版及对应版本的官方导出模板。可从编辑器的「管理导出模板」安装。打开 game/project.godot，按 F5 运行。项目使用 GDScript，无需 .NET。

在本 README 所在目录打开 PowerShell，将 godot 替换为本机 Godot 控制台程序的路径或加入 PATH。

```powershell
$godot = 'godot'
New-Item -ItemType Directory -Force build | Out-Null
& $godot --headless --path game --import
if ($LASTEXITCODE) { throw "导入失败" }
& $godot --headless --path game --export-release "Windows Desktop" "../build/LastLost.exe"
if ($LASTEXITCODE) { throw "导出失败" }
& .\build\LastLost.exe
```

导出路径相对于 game 目录解析。输出为 Windows x86_64 程序，资源包内嵌。build 和 game/.godot 均为本地生成目录，不提交引擎、模板、可执行文件或导入缓存。源素材旁的 .import 和 .uid 保留导入设置与资源标识。

## 操作与外观

WASD 移动，E 互动，J 或 Tab 打开委托，P 或 I 管理权限，M 看地图，Esc 暂停。原型改用 LastLost 用户目录和存档名，没有迁移旧存档。

编辑器直接读取本目录的 skins。为导出程序提供自定义外观时，将 skins 目录复制到 build 下，与 LastLost.exe 同级。详见 [外观说明](skins/README.md)。

## 维护与测试

委托源表位于 Source/委托源表.txt。修改后运行 python Source/jobs.py 重建任务数据。像素画和角色图集由 Source/paint.py 和 Source/skins.py 生成，需要 Python 3 与 Pillow。Source/story_maps.py 生成两张开发地图。正常导出直接使用已入库的游戏资源。

以下命令接续上面的 PowerShell 环境。测试的正常退出路径会停播音乐并等待声音释放。使用 --quit-after 强制截断时，引擎可能报告 Ogg 资源仍被使用。

```powershell
foreach ($test in 'smoke','checkcampaign','check_puzzle','ogg_check') {
    & $godot --headless --path game --script "../docs/tests/$test.gd" -- --qa
    if ($LASTEXITCODE) { throw "$test 测试失败" }
}
```

基线覆盖 64 种流程、44 个任务节点和 30,112 项逻辑检查。音频测试将试听文件输出到 build。音乐授权见 [音乐来源](docs/audio_credits.md)。
