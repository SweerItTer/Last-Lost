# 原型档案

早期构建保留原状，用于回顾设计演化，不是商业发行版本。

## P0 Web 切片（2026-12-20）

[p0-web/](p0-web/) 是最初的原型源文件；本地打开 index.html 可体验。原型的设计、图集和烟雾测试同时留存。它验证基础走路、交互、任务、地图和表里切换的概念，尚不足以代表正作。

主创实际反馈：分辨率过低、物体难以识别，房间空旷且散乱，教程箭头和异常入口太明显，交互提示未及时清除，缺少按阶段解锁能力与真正下一间房间，HTML 只能是交互原型而不能代替原生游戏。不可将旧 README 中的预计时长、技能与界面视为当前要求。

## Godot 4 原生候选（2026-12-20）

随后曾生成原生候选构建（工作名 Relay / 余件），使用 Godot 4，可运行 Windows EXE，含主菜单、日常房间、任务详细列表和权限树等。以下为实际原型截图，而非预期效果图：

| 主菜单 | 书房 |
| --- | --- |
| ![主菜单](godot-preview/screenshots/title.png) | ![书房](godot-preview/screenshots/study.png) |
| 任务 | 工具 |
| ![任务](godot-preview/screenshots/tasks.png) | ![工具](godot-preview/screenshots/tools.png) |

[查看源工程、运行方法和验证范围](godot-preview/source/)。用 Godot 4.5.1 标准版打开 [Relay/project.godot](godot-preview/source/Relay/project.godot)。此处归档的是当时的 GDScript 工程、配套资源和原有测试，含旧剧情与谜题答案。Windows 可执行文件、导出模板和旧版实验材料未收录。

主创未认可候选版的美术、界面密度及叙事效果。正常游玩时长未实际验证；此前剧情任务图与故事是已否决/待重做的提案，不作为主线固定内容。
