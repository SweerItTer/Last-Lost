# LastLost · 早期原型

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

legacy 仅保存更早的任务和逻辑代码片段。可运行版本以 game 内的主场景为准，与六章原型独立导出。
