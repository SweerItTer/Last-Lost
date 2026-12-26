extends RefCounted

# 编辑 Source/委托源表.txt 后执行 Source/jobs.py。
const JOBS = {
	"A1": {
		"id": "A1",
		"title": "第一声铃",
		"hud": "记下预约时间",
		"body": "能听见吗？把刚才那张纸上的\n预约时间记到我的电脑里。",
		"need": "读便签，对照电脑时钟。\n预约表用二十四小时制。",
		"record": "附件　上门搬运预约单",
		"red": "纸角写着「钟又慢了」",
		"after": "已写入清晨四点十七分。",
		"room": 0,
		"clues": [
			"便签：清晨，小钟指向四点十二分。\n师傅说他准时到了。",
			"电脑校时单：桌上小钟慢五分钟。\n本次已替换电池。",
			"钟底贴着两张维修标。"
		],
		"question": "师傅实际几点到？",
		"options": [
			"04:07",
			"04:17",
			"16:17"
		],
		"answer": 1,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "A",
		"prerequisites_all": [],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "",
		"visible_title": "第一声铃",
		"detail_text": "能听见吗？把刚才那张纸上的\n预约时间记到我的电脑里。\n读便签，对照电脑时钟。\n预约表用二十四小时制。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "已写入清晨四点十七分。",
			"branch": "",
			"archive_key": "A1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"A1.left",
			"A1.right",
			"A1.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41700
	},
	"A2": {
		"id": "A2",
		"title": "今日入柜",
		"hud": "清点蓝章件",
		"body": "今天的几样东西别混在一起。\n旧的箱子我还要用。",
		"need": "合计今天入柜的蓝章纸件。\n退件和红章都不入数。",
		"record": "库单　纸件以张计",
		"red": "昨天那栏被茶水洇开了",
		"after": "索引记下四张蓝章纸件。",
		"room": 5,
		"clues": [
			"甲柜：今天蓝章三张，红章一张。\n乙柜：昨天蓝章两张。",
			"丙柜：今天蓝章两张，其中一张\n盖了退件戳。",
			"柜门内侧的蓝印像一只小鲸鱼。"
		],
		"question": "今天收妥几张蓝章件？",
		"options": [
			"三张",
			"五张",
			"四张"
		],
		"answer": 2,
		"required_tools": [
			0
		],
		"reward": 1,
		"chapter": "A",
		"prerequisites_all": [
			"A1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "A1",
		"visible_title": "今日入柜",
		"detail_text": "今天的几样东西别混在一起。\n旧的箱子我还要用。\n合计今天入柜的蓝章纸件。\n退件和红章都不入数。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "索引记下四张蓝章纸件。",
			"branch": "",
			"archive_key": "A2"
		},
		"skill_reward": 1,
		"difficulty_deadline": 110,
		"idle_window": 15,
		"clue_refs": [
			"A2.left",
			"A2.right",
			"A2.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41701
	},
	"A3": {
		"id": "A3",
		"title": "门口的信",
		"hud": "补全签收日期",
		"body": "两封信，我记不清哪封收到了。\n替我补个日期吧。",
		"need": "按邮件编号核对投递与签收。\n补上搬运单的签收日。",
		"record": "来信　两封正件，一封补投通知",
		"red": "补投沿用了旧编号",
		"after": "搬运单签收日补为四月六日。",
		"room": 4,
		"clues": [
			"四月三日寄出：搬运单 31。\n四月四日寄出：电费单 13。",
			"四月五日已签收 13。\n次日补投签收 31。",
			"门下压着第三封信，只是补投通知。"
		],
		"question": "搬运单何时签收？",
		"options": [
			"四月六日",
			"四月三日",
			"四月五日"
		],
		"answer": 0,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "A",
		"prerequisites_all": [
			"A2"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "A2",
		"visible_title": "门口的信",
		"detail_text": "两封信，我记不清哪封收到了。\n替我补个日期吧。\n按邮件编号核对投递与签收。\n补上搬运单的签收日。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "搬运单签收日补为四月六日。",
			"branch": "",
			"archive_key": "A3"
		},
		"skill_reward": 0,
		"difficulty_deadline": 100,
		"idle_window": 15,
		"clue_refs": [
			"A3.left",
			"A3.right",
			"A3.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41702
	},
	"A4": {
		"id": "A4",
		"title": "留空的一栏",
		"hud": "填写交接表",
		"body": "把桌上的表填一下。\n电话先不用填。",
		"need": "按玄关存根填搬运单编号和取件日。\n区分取件与签收。",
		"record": "表单　仅填两个白色格子",
		"red": "联系电话　暂不可编辑",
		"after": "交接表已记下 31 号、四月八日。",
		"room": 0,
		"clues": [
			"玄关存根拓本：搬运 31，电费 13。\n取件在签收两天后。",
			"电脑日历：搬运签收四月六日。\n电费签收四月五日。",
			"灰色电话格下面透着两个数字。"
		],
		"question": "哪一组符合搬运单？",
		"options": [
			"13 号 · 七日",
			"31 号 · 八日",
			"31 号 · 六日"
		],
		"answer": 1,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "A",
		"prerequisites_all": [
			"A2"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "A2",
		"visible_title": "留空的一栏",
		"detail_text": "把桌上的表填一下。\n电话先不用填。\n按玄关存根填搬运单编号和取件日。\n区分取件与签收。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "交接表已记下 31 号、四月八日。",
			"branch": "",
			"archive_key": "A4"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"A4.left",
			"A4.right",
			"A4.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41703
	},
	"A5": {
		"id": "A5",
		"title": "第一批交接",
		"hud": "核对搬运回条",
		"body": "辛苦了。下次能不能多做一点？\n我把打印间开给你。",
		"need": "把两张回条合成一行。\n先写单号，再写签收日和取件日。",
		"record": "附件　门口信件、交接表",
		"red": "纸角多出一行旧地址",
		"after": "首批已交接，印刷室可以用了。",
		"room": 4,
		"clues": [
			"信件回条：31 号于六日签收。\n13 号于五日签收。",
			"交接表：八日搬走 31 号。\n本次不交电费单。",
			"旧日历上的八日画着一把椅子。"
		],
		"question": "交接行怎么写？",
		"options": [
			"31 · 八 · 六",
			"13 · 五 · 八",
			"31 · 六 · 八"
		],
		"answer": 2,
		"required_tools": [
			0
		],
		"reward": 1,
		"chapter": "A",
		"prerequisites_all": [
			"A3",
			"A4"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "A3+A4",
		"visible_title": "第一批交接",
		"detail_text": "辛苦了。下次能不能多做一点？\n我把打印间开给你。\n把两张回条合成一行。\n先写单号，再写签收日和取件日。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "首批已交接，印刷室可以用了。",
			"branch": "",
			"archive_key": "A5"
		},
		"skill_reward": 1,
		"difficulty_deadline": 100,
		"idle_window": 15,
		"clue_refs": [
			"A5.left",
			"A5.right",
			"A5.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41704
	},
	"O1": {
		"id": "O1",
		"title": "找不到的钥匙",
		"hud": "找备用钥匙",
		"body": "我本来要寄回一把备用钥匙。\n空了帮我翻翻吧。",
		"need": "把换过位置的抽屉认出来。\n钥匙留在原来的茶抽屉里。",
		"record": "寄件单　备用钥匙一把",
		"red": "收件人一栏只写了「小茶」",
		"after": "取回备用钥匙，钥匙圈上写着小茶。",
		"room": 5,
		"clues": [
			"搬之前：上层针线，中层茶叶，\n下层信封。",
			"先交换上中两层，再交换中下两层。\n只移动抽屉，不动里面的东西。",
			"茶袋上写着「这回又买错了」。"
		],
		"question": "现在打开哪层？",
		"options": [
			"上层",
			"中层",
			"下层"
		],
		"answer": 0,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "A",
		"prerequisites_all": [
			"A2"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "A2",
		"visible_title": "找不到的钥匙",
		"detail_text": "我本来要寄回一把备用钥匙。\n空了帮我翻翻吧。\n把换过位置的抽屉认出来。\n钥匙留在原来的茶抽屉里。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "取回备用钥匙，钥匙圈上写着小茶。",
			"branch": "",
			"archive_key": "O1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 0,
		"idle_window": 0,
		"clue_refs": [
			"O1.left",
			"O1.right",
			"O1.extra"
		],
		"optional": true,
		"retry_policy": "retry_current",
		"variant_seed": 41705
	},
	"B1": {
		"id": "B1",
		"title": "第二张纸",
		"hud": "复制原件",
		"body": "这个文件再给我一份，原件别动。\n我明早来拿。",
		"need": "用复制工具取件，给副本选落点。\n保留同名原件。",
		"record": "原件　搬运清单 · 定稿",
		"red": "草稿也叫「定稿」",
		"after": "输出盘多了一份盖章清单。",
		"room": 1,
		"clues": [
			"盖章清单在左盘，未盖章的在右盘。\n两份同名。",
			"送印口只收盖章件的副本。\n蓝盘是输出，白盘是废纸。",
			"废纸上都是一模一样的标题。"
		],
		"question": "应该送哪一份？",
		"options": [
			"右盘到蓝盘",
			"左盘到蓝盘",
			"左盘到白盘"
		],
		"answer": 1,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"A5"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "A5",
		"visible_title": "第二张纸",
		"detail_text": "这个文件再给我一份，原件别动。\n我明早来拿。\n用复制工具取件，给副本选落点。\n保留同名原件。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "输出盘多了一份盖章清单。",
			"branch": "",
			"archive_key": "B1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 70,
		"idle_window": 15,
		"clue_refs": [
			"B1.left",
			"B1.right",
			"B1.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41706
	},
	"B2": {
		"id": "B2",
		"title": "夹在中间的页",
		"hud": "配齐四套夹页",
		"body": "打印四套，夹页按编号。\n缺纸就从旁边拿。",
		"need": "每套需要一张蓝夹页和一张白夹页。\n旧版灰底页不用。",
		"record": "送印单　四套同版",
		"red": "灰底和白底印着相同页码",
		"after": "已补两张白夹页，四套齐了。",
		"room": 1,
		"clues": [
			"已印蓝页四张，白页两张。\n另有灰底旧版两张。",
			"夹页顺序：蓝在前，白在后。\n不用重印已经齐全的颜色。",
			"灯下可以看见纸边的灰线。"
		],
		"question": "还缺什么？",
		"options": [
			"两张蓝页",
			"四张白页",
			"两张白页"
		],
		"answer": 2,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"B1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "B1",
		"visible_title": "夹在中间的页",
		"detail_text": "打印四套，夹页按编号。\n缺纸就从旁边拿。\n每套需要一张蓝夹页和一张白夹页。\n旧版灰底页不用。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "已补两张白夹页，四套齐了。",
			"branch": "",
			"archive_key": "B2"
		},
		"skill_reward": 0,
		"difficulty_deadline": 70,
		"idle_window": 15,
		"clue_refs": [
			"B2.left",
			"B2.right",
			"B2.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41707
	},
	"B3": {
		"id": "B3",
		"title": "按你觉得快的来",
		"hud": "选择整理方式",
		"body": "继续。按你觉得快的来。\n午饭之前给我就行。",
		"need": "选择接下来采用的工作方式。\n两种都能交差。",
		"record": "工作台　四套材料",
		"red": "有一张小票卡在页缝里",
		"after": "已按你的习惯安排下一批。",
		"room": 0,
		"clues": [
			"逐页验印能看到每张纸的边角。",
			"批量配套能直接标出缺少的页码。",
			"台灯的开关上沾了蓝墨。"
		],
		"question": "用什么方法整理？",
		"options": [
			"逐页验印",
			"批量配套"
		],
		"answer": -1,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"B2"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "B2",
		"visible_title": "按你觉得快的来",
		"detail_text": "继续。按你觉得快的来。\n午饭之前给我就行。\n选择接下来采用的工作方式。\n两种都能交差。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": -1
		},
		"result_effects": {
			"record": "已按你的习惯安排下一批。",
			"branch": "",
			"archive_key": "B3"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"B3.left",
			"B3.right",
			"B3.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41708
	},
	"B4a": {
		"id": "B4a",
		"title": "骑缝印",
		"hud": "补齐中间页",
		"body": "既然要逐页看，顺便把夹在里面的\n小票收起来吧。",
		"need": "按两侧半枚印章拼出中间页。\n同一接缝两侧图案相同。",
		"record": "第一页和第三页都在",
		"red": "小票比正文窄了一指",
		"after": "三页骑缝印吻合，另存了小票。",
		"room": 1,
		"clues": [
			"第一页右边是半个月亮。\n第三页左边是半朵花。",
			"候选页按左印、右印依次标记。\n合拢后要得到两枚完整印章。",
			"小票边缘有两道铅笔划痕。"
		],
		"question": "应夹进哪张纸？",
		"options": [
			"花与月",
			"月与花",
			"月与月"
		],
		"answer": 1,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"B3"
		],
		"prerequisites_any": [],
		"branch_group": "B4",
		"available_after": "B3",
		"visible_title": "骑缝印",
		"detail_text": "既然要逐页看，顺便把夹在里面的\n小票收起来吧。\n按两侧半枚印章拼出中间页。\n同一接缝两侧图案相同。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "三页骑缝印吻合，另存了小票。",
			"branch": "B4",
			"archive_key": "B4a"
		},
		"skill_reward": 0,
		"difficulty_deadline": 70,
		"idle_window": 15,
		"clue_refs": [
			"B4a.left",
			"B4a.right",
			"B4a.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41709
	},
	"B4b": {
		"id": "B4b",
		"title": "装订机的空响",
		"hud": "补齐漏页",
		"body": "一批过吧。装订机有时会空响，\n留意一下缺页。",
		"need": "一套应有甲、乙、丙各一页。\n按清单补印缺页。",
		"record": "机台　第一、二套已齐",
		"red": "第四套多出一张乙页",
		"after": "已补齐两套，输出标准副本。",
		"room": 1,
		"clues": [
			"第三套只有甲、丙。\n第四套是乙、乙、丙。",
			"多出的乙页已沾胶，不能移用。\n补印顺序按套号从小到大。",
			"废页上有一串褪色的蓝字。"
		],
		"question": "先后补印哪两页？",
		"options": [
			"乙再甲",
			"甲再乙",
			"乙再丙"
		],
		"answer": 0,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"B3"
		],
		"prerequisites_any": [],
		"branch_group": "B4",
		"available_after": "B3",
		"visible_title": "装订机的空响",
		"detail_text": "一批过吧。装订机有时会空响，\n留意一下缺页。\n一套应有甲、乙、丙各一页。\n按清单补印缺页。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "已补齐两套，输出标准副本。",
			"branch": "B4",
			"archive_key": "B4b"
		},
		"skill_reward": 0,
		"difficulty_deadline": 70,
		"idle_window": 15,
		"clue_refs": [
			"B4b.left",
			"B4b.right",
			"B4b.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41710
	},
	"B5": {
		"id": "B5",
		"title": "明天用",
		"hud": "装盒上架",
		"body": "明天用，把它们都放在这里。\n我不想再拆箱了。",
		"need": "四套一起装盒。只选明日出库、\n容量足够且没有旧件的箱子。",
		"record": "库单　四套不可拆分",
		"red": "旧件箱换过一次标签",
		"after": "四套都已装妥，架号写回了清单。",
		"room": 5,
		"clues": [
			"甲箱空，容量三套。\n乙箱空，容量四套。",
			"丙箱还有旧件。甲、乙明早出库。\n旧件要等下周。",
			"架子下面滚着一小段透明胶。"
		],
		"question": "整批装入哪一箱？",
		"options": [
			"甲箱",
			"丙箱",
			"乙箱"
		],
		"answer": 2,
		"required_tools": [
			1
		],
		"reward": 1,
		"chapter": "B",
		"prerequisites_all": [],
		"prerequisites_any": [
			"B4a",
			"B4b"
		],
		"branch_group": "",
		"available_after": "B4a/B4b",
		"visible_title": "明天用",
		"detail_text": "明天用，把它们都放在这里。\n我不想再拆箱了。\n四套一起装盒。只选明日出库、\n容量足够且没有旧件的箱子。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "四套都已装妥，架号写回了清单。",
			"branch": "",
			"archive_key": "B5"
		},
		"skill_reward": 1,
		"difficulty_deadline": 110,
		"idle_window": 15,
		"clue_refs": [
			"B5.left",
			"B5.right",
			"B5.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41711
	},
	"B6": {
		"id": "B6",
		"title": "少问一次",
		"hud": "整理工作偏好",
		"body": "你可不可以别每一次都问我该怎么做？\n算了，能自己定的就自己定吧。",
		"need": "按工作台的批注设定自动收纳规则。\n原件有冲突时仍要询问。",
		"record": "偏好　重复副本与冲突原件",
		"red": "「全部自动」被划去一次",
		"after": "重复副本自动归类，原件冲突待询。",
		"room": 0,
		"clues": [
			"便签：重复副本按批次归好。\n我不想每一份都点头。",
			"工作台红签：不同内容的同名原件\n必须先问清楚。",
			"有一条没发出的回复「我明白了」。"
		],
		"question": "什么情况保留询问？",
		"options": [
			"原件冲突",
			"每张副本",
			"全部静默"
		],
		"answer": 0,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"B5"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "B5",
		"visible_title": "少问一次",
		"detail_text": "你可不可以别每一次都问我该怎么做？\n算了，能自己定的就自己定吧。\n按工作台的批注设定自动收纳规则。\n原件有冲突时仍要询问。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "重复副本自动归类，原件冲突待询。",
			"branch": "",
			"archive_key": "B6"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"B6.left",
			"B6.right",
			"B6.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41712
	},
	"O2": {
		"id": "O2",
		"title": "印反的小票",
		"hud": "翻查误印票",
		"body": "有张小票印坏了。\n不用急，找到就替我记一笔。",
		"need": "对照正反面，确认被划掉的编号。\n背面是透过来的镜像。",
		"record": "留底　反面朝上",
		"red": "铅笔写着「不要补印」",
		"after": "误印件已留底，没有补印。",
		"room": 1,
		"clues": [
			"正面残留的末位是四。\n票号固定为两位。",
			"从背面透出的首位是一个圆圈。\n本批编号从 01 到 09。",
			"铅笔把住址也一并划掉了。"
		],
		"question": "原来的编号是什么？",
		"options": [
			"40",
			"04",
			"14"
		],
		"answer": 1,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "B",
		"prerequisites_all": [
			"B5"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "B5",
		"visible_title": "印反的小票",
		"detail_text": "有张小票印坏了。\n不用急，找到就替我记一笔。\n对照正反面，确认被划掉的编号。\n背面是透过来的镜像。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "误印件已留底，没有补印。",
			"branch": "",
			"archive_key": "O2"
		},
		"skill_reward": 0,
		"difficulty_deadline": 0,
		"idle_window": 0,
		"clue_refs": [
			"O2.left",
			"O2.right",
			"O2.extra"
		],
		"optional": true,
		"retry_policy": "retry_current",
		"variant_seed": 41713
	},
	"C1": {
		"id": "C1",
		"title": "换过位置的柜子",
		"hud": "重排档案",
		"body": "归档库的东西换过位置。\n麻烦你照新标签排一下。",
		"need": "按月份、材料、版本定位。\n移动纸质原件，不留两份。",
		"record": "移交　四月纸质原件",
		"red": "旧柜的标签还没撕干净",
		"after": "原件移到中层纸柜，旧位置已登记。",
		"room": 2,
		"clues": [
			"三月在顶层，随后每月下一层。\n每层左纸右盘。",
			"平抽屉收副本，深抽屉收原件。",
			"上一次移柜的人留下了索引卡。"
		],
		"question": "该移入哪只抽屉？",
		"options": [
			"中左深屉",
			"中右深屉",
			"下左平屉"
		],
		"answer": 0,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"B6"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "B6",
		"visible_title": "换过位置的柜子",
		"detail_text": "归档库的东西换过位置。\n麻烦你照新标签排一下。\n按月份、材料、版本定位。\n移动纸质原件，不留两份。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "原件移到中层纸柜，旧位置已登记。",
			"branch": "",
			"archive_key": "C1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"C1.left",
			"C1.right",
			"C1.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41714
	},
	"C2": {
		"id": "C2",
		"title": "同名的两联",
		"hud": "定位重复登记",
		"body": "有两份东西名字一模一样。\n替我看看，别把原件弄丢了。",
		"need": "找出同名且印章、页数均相同的一对。\n只移走其中的重复件。",
		"record": "柜签　三张都叫住户登记",
		"red": "有一枚印章刻反了",
		"after": "甲、丙列入同组，乙仍单独保存。",
		"room": 2,
		"clues": [
			"甲：圆章两页。乙：方章两页。\n两张都写着「登记」。",
			"丙：两页，章沿是一整圈，没有角。",
			"乙纸的签名处压着一道折痕。"
		],
		"question": "哪一对符合重复规则？",
		"options": [
			"甲乙",
			"甲丙",
			"乙丙"
		],
		"answer": 1,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"C1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "C1",
		"visible_title": "同名的两联",
		"detail_text": "有两份东西名字一模一样。\n替我看看，别把原件弄丢了。\n找出同名且印章、页数均相同的一对。\n只移走其中的重复件。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "甲、丙列入同组，乙仍单独保存。",
			"branch": "",
			"archive_key": "C2"
		},
		"skill_reward": 0,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"C2.left",
			"C2.right",
			"C2.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41715
	},
	"C3": {
		"id": "C3",
		"title": "钥匙上的刻痕",
		"hud": "打开封存柜",
		"body": "柜子锁住了。备用钥匙藏在哪儿，\n我也记不住了。",
		"need": "依照柜门图案选择工具盒的锁码。\n把里面的登记移入待核架。",
		"record": "线索　衣柜、坐垫、壁画",
		"red": "锁牌刻着 04",
		"after": "柜内只有一张编号登记，尚未签字。",
		"room": 5,
		"clues": [
			"衣柜两扇门，坐垫四颗扣。\n壁画里一只船。",
			"工具盒从左到右刻着：船、门、扣。\n刻痕下有三只转轮。",
			"盒盖上有块褪色的布，像茶巾。"
		],
		"question": "转轮次序？",
		"options": [
			"241",
			"421",
			"124"
		],
		"answer": 2,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"C1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "C1",
		"visible_title": "钥匙上的刻痕",
		"detail_text": "柜子锁住了。备用钥匙藏在哪儿，\n我也记不住了。\n依照柜门图案选择工具盒的锁码。\n把里面的登记移入待核架。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "柜内只有一张编号登记，尚未签字。",
			"branch": "",
			"archive_key": "C3"
		},
		"skill_reward": 0,
		"difficulty_deadline": 110,
		"idle_window": 15,
		"clue_refs": [
			"C3.left",
			"C3.right",
			"C3.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41716
	},
	"C4": {
		"id": "C4",
		"title": "两个状态",
		"hud": "确定报告口径",
		"body": "这一项不必再问，状态按我说的。\n你把表整理得能看就好。",
		"need": "决定报告采用的整理方式。\n两种方式都留存项目历史。",
		"record": "关联　04 号登记与最新委托",
		"red": "两项状态不能同时显示",
		"after": "已选定交班报告的格式。",
		"room": 2,
		"clues": [
			"手写旧联：04 仍在。\n签名栏空白。",
			"新委托：04 已迁出。\n显示栏只能容纳一个状态。",
			"复写纸上有一处干了的水渍。"
		],
		"question": "采用哪种报告格式？",
		"options": [
			"并列备注",
			"按最新委托显示"
		],
		"answer": -1,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"C2",
			"C3"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "C2+C3",
		"visible_title": "两个状态",
		"detail_text": "这一项不必再问，状态按我说的。\n你把表整理得能看就好。\n决定报告采用的整理方式。\n两种方式都留存项目历史。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": -1
		},
		"result_effects": {
			"record": "已选定交班报告的格式。",
			"branch": "",
			"archive_key": "C4"
		},
		"skill_reward": 0,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"C4.left",
			"C4.right",
			"C4.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41717
	},
	"C5a": {
		"id": "C5a",
		"title": "折角的复写纸",
		"hud": "并列两份登记",
		"body": "两份都要留？好，那就加个备注。\n主表可别给我写两行。",
		"need": "按折角对应原联和复写联。\n状态冲突时将主表列为待确认。",
		"record": "归档　04 双联",
		"red": "复写联的签名栏也是空的",
		"after": "04 待确认。两份原始状态均已入档。",
		"room": 2,
		"clues": [
			"左折角是旧联「仍在」。\n右折角是新联「已迁出」。",
			"备注栏顺序为新、旧。\n有冲突时不能直接确认。",
			"折痕穿过一张模糊的照片。"
		],
		"question": "备注顺序与主表状态？",
		"options": [
			"右左 · 待确认",
			"左右 · 待确认",
			"右左 · 已确认"
		],
		"answer": 0,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"C4"
		],
		"prerequisites_any": [],
		"branch_group": "C5",
		"available_after": "C4",
		"visible_title": "折角的复写纸",
		"detail_text": "两份都要留？好，那就加个备注。\n主表可别给我写两行。\n按折角对应原联和复写联。\n状态冲突时将主表列为待确认。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "04 待确认。两份原始状态均已入档。",
			"branch": "C5",
			"archive_key": "C5a"
		},
		"skill_reward": 0,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"C5a.left",
			"C5a.right",
			"C5a.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41718
	},
	"C5b": {
		"id": "C5b",
		"title": "只换显示栏",
		"hud": "更新报告状态",
		"body": "照刚才说的填吧。\n老表还要对账，别把它动了。",
		"need": "把最新口径移入展示列。\n旧值留在历史，签名照原件。",
		"record": "归档　04 单行报告",
		"red": "新口径没有附签名",
		"after": "04 显示已迁出。旧值仍在历史中。",
		"room": 2,
		"clues": [
			"旧表：仍在，签名空白。\n新委托：已迁出。",
			"第一格是展示，第二格为历史。\n签名只能照录。",
			"表边有一次修改时间。"
		],
		"question": "哪种填法符合列序？",
		"options": [
			"仍在 · 已迁出 · 空",
			"已迁出 · 仍在 · 空",
			"已迁出 · 仍在 · 已签"
		],
		"answer": 1,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"C4"
		],
		"prerequisites_any": [],
		"branch_group": "C5",
		"available_after": "C4",
		"visible_title": "只换显示栏",
		"detail_text": "照刚才说的填吧。\n老表还要对账，别把它动了。\n把最新口径移入展示列。\n旧值留在历史，签名照原件。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "04 显示已迁出。旧值仍在历史中。",
			"branch": "C5",
			"archive_key": "C5b"
		},
		"skill_reward": 0,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"C5b.left",
			"C5b.right",
			"C5b.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41719
	},
	"C6": {
		"id": "C6",
		"title": "封条",
		"hud": "封存三份材料",
		"body": "封好就不用再拆了。\n我在门口等你。",
		"need": "依次移入原件、重复件索引和报告。\n按架号提交封存组合。",
		"record": "封存单　缺一份都不能上锁",
		"red": "签收格只有一人宽",
		"after": "用户「原来你真能替我把事情做完。」",
		"room": 2,
		"clues": [
			"原件放在二架。重复件本身在三架，\n索引在一架。",
			"报告在四架。五架是空白表。\n封条顺序为原件、索引、报告。",
			"封条底下粘着半个旧地址。"
		],
		"question": "填入哪组架号？",
		"options": [
			"234",
			"314",
			"214"
		],
		"answer": 2,
		"required_tools": [
			2
		],
		"reward": 1,
		"chapter": "C",
		"prerequisites_all": [],
		"prerequisites_any": [
			"C5a",
			"C5b"
		],
		"branch_group": "",
		"available_after": "C5a/C5b",
		"visible_title": "封条",
		"detail_text": "封好就不用再拆了。\n我在门口等你。\n依次移入原件、重复件索引和报告。\n按架号提交封存组合。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "用户「原来你真能替我把事情做完。」",
			"branch": "",
			"archive_key": "C6"
		},
		"skill_reward": 1,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"C6.left",
			"C6.right",
			"C6.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41720
	},
	"O3": {
		"id": "O3",
		"title": "旧播放器",
		"hud": "听两段旧带",
		"body": "那个播放器还能用吗？\n试一下，别开太响。",
		"need": "读两条音轨的速度和音量。\n选能让两声关门重合的设置。",
		"record": "录音　水开之前",
		"red": "两条带子的底噪一模一样",
		"after": "两声关门叠在一起，水壶响了。",
		"room": 5,
		"clues": [
			"甲轨正常播放，第六秒关门。\n乙轨在第三秒关门。",
			"乙轨的声音响一倍。\n速度减半会让声音出现得更迟。",
			"一只杯子的把手被胶带缠了两圈。"
		],
		"question": "乙轨如何与甲轨对齐？",
		"options": [
			"半速半音量",
			"倍速半音量",
			"原速双音量"
		],
		"answer": 0,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "C",
		"prerequisites_all": [
			"C6"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "C6",
		"visible_title": "旧播放器",
		"detail_text": "那个播放器还能用吗？\n试一下，别开太响。\n读两条音轨的速度和音量。\n选能让两声关门重合的设置。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "两声关门叠在一起，水壶响了。",
			"branch": "",
			"archive_key": "O3"
		},
		"skill_reward": 0,
		"difficulty_deadline": 0,
		"idle_window": 0,
		"clue_refs": [
			"O3.left",
			"O3.right",
			"O3.extra"
		],
		"optional": true,
		"retry_policy": "retry_current",
		"variant_seed": 41721
	},
	"D1": {
		"id": "D1",
		"title": "灯下的旧版本",
		"hud": "圈出三处差异",
		"body": "有人改过这里。\n能不能让我知道哪里不一样？",
		"need": "逐行核对旧版和新版。\n只记录不同的行号。",
		"record": "维护单　四行短表",
		"red": "新版没有留下修改人",
		"after": "已圈出三行，维护员开放了比对台。",
		"room": 6,
		"clues": [
			"旧版：一白灯，二单面，\n三铜钥匙，四长铃。",
			"新版：一黄灯，二双面，\n三铜钥匙，四短铃。",
			"柜里还挂着那把铜钥匙。"
		],
		"question": "哪三行变了？",
		"options": [
			"123",
			"124",
			"234"
		],
		"answer": 1,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "D",
		"prerequisites_all": [
			"C6"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "C6",
		"visible_title": "灯下的旧版本",
		"detail_text": "有人改过这里。\n能不能让我知道哪里不一样？\n逐行核对旧版和新版。\n只记录不同的行号。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "已圈出三行，维护员开放了比对台。",
			"branch": "",
			"archive_key": "D1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 120,
		"idle_window": 15,
		"clue_refs": [
			"D1.left",
			"D1.right",
			"D1.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41722
	},
	"D2": {
		"id": "D2",
		"title": "项目去向",
		"hud": "过滤项目索引",
		"body": "我找不到原来的项目。\n把你能找到的东西列给我。",
		"need": "比对房间索引与访问表。\n只列出能读取的四月原件。",
		"record": "索引　储藏、印刷、档案",
		"red": "有个项目只剩下标题",
		"after": "档案室的四月原件已列入清单。",
		"room": 6,
		"clues": [
			"印刷室：四月副本。\n储藏间、档案室：四月原件。",
			"储藏间原件封存，仅可见标题。\n另外两处可读。",
			"索引背面的铅笔字写着「搬家」。"
		],
		"question": "应列出哪间房？",
		"options": [
			"储藏间",
			"印刷室",
			"档案室"
		],
		"answer": 2,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "D",
		"prerequisites_all": [
			"D1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D1",
		"visible_title": "项目去向",
		"detail_text": "我找不到原来的项目。\n把你能找到的东西列给我。\n比对房间索引与访问表。\n只列出能读取的四月原件。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "档案室的四月原件已列入清单。",
			"branch": "",
			"archive_key": "D2"
		},
		"skill_reward": 0,
		"difficulty_deadline": 120,
		"idle_window": 15,
		"clue_refs": [
			"D2.left",
			"D2.right",
			"D2.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41723
	},
	"D3": {
		"id": "D3",
		"title": "总是多出来的一项",
		"hud": "核对只读缓存",
		"body": "有一项旧缓存总出现。\n不影响的话先别动。",
		"need": "找出内容没变且只读的缓存。\n登记它，不改写。",
		"record": "缓存表　两次启动快照",
		"red": "条目时间比第二次开机还早",
		"after": "只读缓存已登记，原内容未动。",
		"room": 6,
		"clues": [
			"第一次：甲 17、乙 42、丙 18。\n甲乙只读，丙可写。",
			"第二次：甲 17、乙 24、丙 18。",
			"便签背面沾着淡淡的茶垢。"
		],
		"question": "哪一项符合两条要求？",
		"options": [
			"甲",
			"乙",
			"丙"
		],
		"answer": 0,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "D",
		"prerequisites_all": [
			"D2"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D2",
		"visible_title": "总是多出来的一项",
		"detail_text": "有一项旧缓存总出现。\n不影响的话先别动。\n找出内容没变且只读的缓存。\n登记它，不改写。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "只读缓存已登记，原内容未动。",
			"branch": "",
			"archive_key": "D3"
		},
		"skill_reward": 0,
		"difficulty_deadline": 120,
		"idle_window": 15,
		"clue_refs": [
			"D3.left",
			"D3.right",
			"D3.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41724
	},
	"D4": {
		"id": "D4",
		"title": "台灯和打印机",
		"hud": "接回旧设备",
		"body": "小修一下灯和打印机器。\n别影响原件。",
		"need": "比对接口图形，选择一条旁路。\n让旧设备两端仍能接上。",
		"record": "玩具接线板　图案相同才能相连",
		"red": "原件托盘不可断开",
		"after": "灯又亮了，旧打印机留在原位。",
		"room": 6,
		"clues": [
			"灯的接头是月亮。\n打印机的接头是星星。",
			"短线是月到圆，长线是圆到星。\n备用线是花到星，接头不可反插。",
			"柜里还有根旧线，断在中间。"
		],
		"question": "从灯到打印机依次用哪两根？",
		"options": [
			"长和短",
			"短和长",
			"短和备用"
		],
		"answer": 1,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "D",
		"prerequisites_all": [
			"D2"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D2",
		"visible_title": "台灯和打印机",
		"detail_text": "小修一下灯和打印机器。\n别影响原件。\n比对接口图形，选择一条旁路。\n让旧设备两端仍能接上。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "灯又亮了，旧打印机留在原位。",
			"branch": "",
			"archive_key": "D4"
		},
		"skill_reward": 0,
		"difficulty_deadline": 120,
		"idle_window": 15,
		"clue_refs": [
			"D4.left",
			"D4.right",
			"D4.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41725
	},
	"D5": {
		"id": "D5",
		"title": "维修回单",
		"hud": "合并两份检查结果",
		"body": "能亮就行。你把检查结果也附上，\n下回就不用问我了。",
		"need": "合并缓存核验和设备检查。\n只在影印联试写，保留原记录。",
		"record": "依赖　缓存表、接线板",
		"red": "原件一栏是灰色的",
		"after": "影印联写入甲与圆，原件未变。",
		"room": 6,
		"clues": [
			"核验：甲未改，乙已变。\n维护单只收未变的只读项。",
			"灯和打印机之间用圆形接头转接。\n回单第二格填转接图案。",
			"纸底透出一个模糊的零。"
		],
		"question": "影印联应填什么？",
		"options": [
			"乙和圆",
			"甲和星",
			"甲和圆"
		],
		"answer": 2,
		"required_tools": [
			4
		],
		"reward": 1,
		"chapter": "D",
		"prerequisites_all": [
			"D3",
			"D4"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D3+D4",
		"visible_title": "维修回单",
		"detail_text": "能亮就行。你把检查结果也附上，\n下回就不用问我了。\n合并缓存核验和设备检查。\n只在影印联试写，保留原记录。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "影印联写入甲与圆，原件未变。",
			"branch": "",
			"archive_key": "D5"
		},
		"skill_reward": 1,
		"difficulty_deadline": 120,
		"idle_window": 15,
		"clue_refs": [
			"D5.left",
			"D5.right",
			"D5.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41726
	},
	"D6": {
		"id": "D6",
		"title": "跑一趟试试",
		"hud": "完成传输演练",
		"body": "以后传文件快一点。\n先拿空袋走一趟，看赶不赶得上。",
		"need": "对照传输路线与开放时段，\n选出能准时交袋的路线。",
		"record": "演练　空袋一只",
		"red": "第一次送达仅算演练",
		"after": "演练通过，传输加速可申请。",
		"room": 3,
		"clues": [
			"直道四格，绕道六格。\n试走每格需要一拍。",
			"接收台第五拍关闭。\n直道今天畅通，捷径暂停使用。",
			"空袋里有张没写名字的卡片。"
		],
		"question": "按演练速度该走哪里？",
		"options": [
			"直道",
			"绕道",
			"捷径"
		],
		"answer": 0,
		"required_tools": [
			4
		],
		"reward": 1,
		"chapter": "D",
		"prerequisites_all": [
			"D5"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D5",
		"visible_title": "跑一趟试试",
		"detail_text": "以后传文件快一点。\n先拿空袋走一趟，看赶不赶得上。\n对照传输路线与开放时段，\n选出能准时交袋的路线。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "演练通过，传输加速可申请。",
			"branch": "",
			"archive_key": "D6"
		},
		"skill_reward": 1,
		"difficulty_deadline": 90,
		"idle_window": 15,
		"clue_refs": [
			"D6.left",
			"D6.right",
			"D6.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41727
	},
	"O4": {
		"id": "O4",
		"title": "等在门外",
		"hud": "核对取消通知",
		"body": "顺便帮我看一下旧日程。\n哪次取消没告诉对方？",
		"need": "比对取消清单和送达记录。\n找出漏掉的那一次。",
		"record": "日程　四月探访",
		"red": "通知名单中没有收信地址",
		"after": "八日没有通知。纸上写着「今天还是没来」。",
		"room": 4,
		"clues": [
			"取消：六日、八日。\n十日照常。",
			"通知已送达：六日取消、十日提醒。\n没有其他回条。",
			"日历下压着一张写了三次的便签。"
		],
		"question": "哪天的取消通知缺失？",
		"options": [
			"六日",
			"八日",
			"十日"
		],
		"answer": 1,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "D",
		"prerequisites_all": [
			"D6"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D6",
		"visible_title": "等在门外",
		"detail_text": "顺便帮我看一下旧日程。\n哪次取消没告诉对方？\n比对取消清单和送达记录。\n找出漏掉的那一次。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "八日没有通知。纸上写着「今天还是没来」。",
			"branch": "",
			"archive_key": "O4"
		},
		"skill_reward": 0,
		"difficulty_deadline": 0,
		"idle_window": 0,
		"clue_refs": [
			"O4.left",
			"O4.right",
			"O4.extra"
		],
		"optional": true,
		"retry_policy": "retry_current",
		"variant_seed": 41728
	},
	"E1": {
		"id": "E1",
		"title": "三只信袋",
		"hud": "分发首批文件",
		"body": "先替我跑一趟。\n加急的黄袋放在最前面。",
		"need": "加速运送信袋。按黄、蓝、白的顺序\n核对收件室、书房和档案室的去向。",
		"record": "蓝袋留底，另两袋移交原件",
		"red": "蓝袋收件栏改过两次",
		"after": "黄袋送收件室，蓝副本送书房，白归档。",
		"room": 3,
		"clues": [
			"黄袋给收件室。蓝袋要留原件，\n副本送往挂着小钟的书房。",
			"白袋装着归档原件，送档案室。\n接收顺序与袋色一致。",
			"纸袋上还有一层旧邮戳。"
		],
		"question": "按顺序交付哪三件？",
		"options": [
			"黄副本蓝原件白原件",
			"黄原件蓝原件白副本",
			"黄原件蓝副本白原件"
		],
		"answer": 2,
		"required_tools": [
			3
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"D6"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "D6",
		"visible_title": "三只信袋",
		"detail_text": "先替我跑一趟。\n加急的黄袋放在最前面。\n加速运送信袋。按黄、蓝、白的顺序\n核对收件室、书房和档案室的去向。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "黄袋送收件室，蓝副本送书房，白归档。",
			"branch": "",
			"archive_key": "E1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 90,
		"idle_window": 15,
		"clue_refs": [
			"E1.left",
			"E1.right",
			"E1.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41729
	},
	"E2": {
		"id": "E2",
		"title": "先送哪一件",
		"hud": "安排两件急件",
		"body": "我有点赶，你应该能安排得过来。\n别让拿印章的人白跑。",
		"need": "加速交送两件材料。给每件留一轮，\n盖章必须赶在窗口关闭前。",
		"record": "窗口　同一轮只能处理一件",
		"red": "有人提前取走了叫号纸",
		"after": "先盖章再收信，两件都已交接。",
		"room": 7,
		"clues": [
			"印章窗口只开第一轮。\n信袋窗口两轮都开。",
			"每件占一轮，不能并交。\n第二轮结束后停收。",
			"桌下有张废弃的等候号。"
		],
		"question": "该怎么安排？",
		"options": [
			"先章后信",
			"先信后章",
			"同时交件"
		],
		"answer": 0,
		"required_tools": [
			3
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"E1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "E1",
		"visible_title": "先送哪一件",
		"detail_text": "我有点赶，你应该能安排得过来。\n别让拿印章的人白跑。\n加速交送两件材料。给每件留一轮，\n盖章必须赶在窗口关闭前。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "先盖章再收信，两件都已交接。",
			"branch": "",
			"archive_key": "E2"
		},
		"skill_reward": 0,
		"difficulty_deadline": 130,
		"idle_window": 15,
		"clue_refs": [
			"E2.left",
			"E2.right",
			"E2.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41730
	},
	"E3a": {
		"id": "E3a",
		"title": "再核一次",
		"hud": "复核缺失页",
		"body": "愿意多看一遍也好。\n别整包重送，纸不够了。",
		"need": "比对源件和收件结果，\n仅重传不一致的那页。",
		"record": "校验单　逐页核对",
		"red": "上一份清单只核了总页数",
		"after": "第二页已重送，逐页校验完成。",
		"room": 3,
		"clues": [
			"源件按页排列：白月、蓝花、红星。",
			"收件按页排列：白月、蓝月、红星。\n每页图形和颜色都要吻合。",
			"夹纸处有个星形小孔。"
		],
		"question": "重传哪一页？",
		"options": [
			"第一张白月",
			"第二张蓝花",
			"第三张红星"
		],
		"answer": 1,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"E2"
		],
		"prerequisites_any": [],
		"branch_group": "E3",
		"available_after": "E2",
		"visible_title": "再核一次",
		"detail_text": "愿意多看一遍也好。\n别整包重送，纸不够了。\n比对源件和收件结果，\n仅重传不一致的那页。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "第二页已重送，逐页校验完成。",
			"branch": "E3",
			"archive_key": "E3a"
		},
		"skill_reward": 0,
		"difficulty_deadline": 90,
		"idle_window": 15,
		"clue_refs": [
			"E3a.left",
			"E3a.right",
			"E3a.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41731
	},
	"E3b": {
		"id": "E3b",
		"title": "短程接力",
		"hud": "加速接力交件",
		"body": "一趟太重就分开跑。\n别堵着回程的车。",
		"need": "加速送件，避开占用的站台。\n第二趟不得重复第一趟的站台。",
		"record": "接力　先外袋，后内袋",
		"red": "只记上次确认时间",
		"after": "外袋走西，内袋走东。已记确认时间。",
		"room": 3,
		"clues": [
			"首趟东站占用，西站空闲。\n外袋只能走空站。",
			"第二趟两站都开，回程占用刚用的站。",
			"纸上印着一对旧鞋印。"
		],
		"question": "两趟先后走哪边？",
		"options": [
			"东再西",
			"西再西",
			"西再东"
		],
		"answer": 2,
		"required_tools": [
			3
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"E2"
		],
		"prerequisites_any": [],
		"branch_group": "E3",
		"available_after": "E2",
		"visible_title": "短程接力",
		"detail_text": "一趟太重就分开跑。\n别堵着回程的车。\n加速送件，避开占用的站台。\n第二趟不得重复第一趟的站台。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "外袋走西，内袋走东。已记确认时间。",
			"branch": "E3",
			"archive_key": "E3b"
		},
		"skill_reward": 0,
		"difficulty_deadline": 90,
		"idle_window": 15,
		"clue_refs": [
			"E3b.left",
			"E3b.right",
			"E3b.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41732
	},
	"E4": {
		"id": "E4",
		"title": "一张没回话的回条",
		"hud": "验收三件材料",
		"body": "两份归档，还有一份普通件。\n看看是不是都到站了。",
		"need": "加速交件，按接收章统计到站数。\n另算目标应答数。",
		"record": "回执　盖章和应答分开记",
		"red": "已接收 · 目标无应答",
		"after": "三件到站，两件应答。编号 04 已入库。",
		"room": 7,
		"clues": [
			"归档甲、归档乙都盖了接收章。\n甲有应答，乙写着「04 无应答」。",
			"普通件已盖章，有应答。\n无应答不会撤销接收章。",
			"空白处印着一行字「仅代表到站」。"
		],
		"question": "到站数与应答数分别是？",
		"options": [
			"三与二",
			"二与二",
			"三与三"
		],
		"answer": 0,
		"required_tools": [
			3
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [],
		"prerequisites_any": [
			"E3a",
			"E3b"
		],
		"branch_group": "",
		"available_after": "E3a/E3b",
		"visible_title": "一张没回话的回条",
		"detail_text": "两份归档，还有一份普通件。\n看看是不是都到站了。\n加速交件，按接收章统计到站数。\n另算目标应答数。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "三件到站，两件应答。编号 04 已入库。",
			"branch": "",
			"archive_key": "E4"
		},
		"skill_reward": 0,
		"difficulty_deadline": 130,
		"idle_window": 15,
		"clue_refs": [
			"E4.left",
			"E4.right",
			"E4.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41733
	},
	"E5": {
		"id": "E5",
		"title": "全绿就行",
		"hud": "核对交付颜色",
		"body": "别再问了，我只想看全绿。\n你照面板的规矩来就行。",
		"need": "比对面板规则与收件章。\n只填能亮绿灯的件数。",
		"record": "状态表　仅检查到站",
		"red": "「对方确认」未勾选",
		"after": "三盏灯都亮了。没有新增应答。",
		"room": 7,
		"clues": [
			"面板规则：盖接收章亮绿灯。\n不检查是否有人回答。",
			"三件都已盖章。\n仍然只有两件收到应答。",
			"一盏灯后面垫着半张名片。"
		],
		"question": "面板该亮几盏绿灯？",
		"options": [
			"两盏",
			"三盏",
			"一盏"
		],
		"answer": 1,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"E4"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "E4",
		"visible_title": "全绿就行",
		"detail_text": "别再问了，我只想看全绿。\n你照面板的规矩来就行。\n比对面板规则与收件章。\n只填能亮绿灯的件数。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "三盏灯都亮了。没有新增应答。",
			"branch": "",
			"archive_key": "E5"
		},
		"skill_reward": 0,
		"difficulty_deadline": 130,
		"idle_window": 15,
		"clue_refs": [
			"E5.left",
			"E5.right",
			"E5.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41734
	},
	"E6": {
		"id": "E6",
		"title": "写回总表",
		"hud": "汇总本批交付",
		"body": "好，我看见了。\n给我一个能直接交班的数字。",
		"need": "按归档数、普通件数、未应答数\n填写本批汇总。",
		"record": "交接　按件计，不按趟次计",
		"red": "重复送达不新增件数",
		"after": "总表已交。用户发来了收工清单。",
		"room": 0,
		"clues": [
			"到站三件：两份归档，一份普通件。\n原件重送仍算一件。",
			"三件中两件有应答。\n最后一格只填没有应答的数量。",
			"表格背面是上周的同一组数字。"
		],
		"question": "这三格依次怎么填？",
		"options": [
			"二一二",
			"三一零",
			"二一一"
		],
		"answer": 2,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"E5"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "E5",
		"visible_title": "写回总表",
		"detail_text": "好，我看见了。\n给我一个能直接交班的数字。\n按归档数、普通件数、未应答数\n填写本批汇总。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "总表已交。用户发来了收工清单。",
			"branch": "",
			"archive_key": "E6"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"E6.left",
			"E6.right",
			"E6.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41735
	},
	"O5": {
		"id": "O5",
		"title": "同一个印章",
		"hud": "对照新旧回执",
		"body": "这台机器好像多印了一张。\n有空看看是不是重了。",
		"need": "按编号和时间匹配旧联与新联。\n把变化的字段留底。",
		"record": "校验　同一时刻的两张纸",
		"red": "打印时间相隔一天",
		"after": "留底：04 的应答栏从空白变成无应答。",
		"room": 6,
		"clues": [
			"旧联：04，04:17，已接收。\n应答栏空白。",
			"新联：04，04:17，已接收。\n应答栏补了「无应答」。",
			"盖印的位置连一毫米都没挪。"
		],
		"question": "哪一栏有变化？",
		"options": [
			"应答",
			"编号",
			"到站时间"
		],
		"answer": 0,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "E",
		"prerequisites_all": [
			"E5"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "E5",
		"visible_title": "同一个印章",
		"detail_text": "这台机器好像多印了一张。\n有空看看是不是重了。\n按编号和时间匹配旧联与新联。\n把变化的字段留底。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "留底：04 的应答栏从空白变成无应答。",
			"branch": "",
			"archive_key": "O5"
		},
		"skill_reward": 0,
		"difficulty_deadline": 0,
		"idle_window": 0,
		"clue_refs": [
			"O5.left",
			"O5.right",
			"O5.extra"
		],
		"optional": true,
		"retry_policy": "retry_current",
		"variant_seed": 41736
	},
	"F1": {
		"id": "F1",
		"title": "新的桌面",
		"hud": "整理工作区",
		"body": "帮我腾一张干净的桌子。\n换了地方，我还得接着干活。",
		"need": "复制要保留的内容。先放常用文件，\n再放参考件，借来的东西归还。",
		"record": "清单　工作表、手册、借用章",
		"red": "桌面上留着一只浅色杯印",
		"after": "新桌面有工作表与手册，借用章归还。",
		"room": 0,
		"clues": [
			"工作表每天用。手册只在出错时翻。\n这两件都要留副本。",
			"印章是向夜班借的，今天到期。\n新桌面只能放两件。",
			"杯印有两圈，大小不同。"
		],
		"question": "新桌面从左到右摆什么？",
		"options": [
			"手册再工作表",
			"工作表再手册",
			"工作表再印章"
		],
		"answer": 1,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [
			"E6"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "E6",
		"visible_title": "新的桌面",
		"detail_text": "帮我腾一张干净的桌子。\n换了地方，我还得接着干活。\n复制要保留的内容。先放常用文件，\n再放参考件，借来的东西归还。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "新桌面有工作表与手册，借用章归还。",
			"branch": "",
			"archive_key": "F1"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"F1.left",
			"F1.right",
			"F1.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41737
	},
	"F2": {
		"id": "F2",
		"title": "日历多翻了一页",
		"hud": "更新交接日期",
		"body": "日历翻过页了。\n把今天的日期写上，时间沿用旧的。",
		"need": "区分预约日和实际交接日。\n时刻照录最初的电脑便签。",
		"record": "预约底联　四月八日",
		"red": "旧日志仍停在 04:17",
		"after": "已填四月九日清晨四点十七分。",
		"room": 4,
		"clues": [
			"旧便签：四月八日 04:17。\n小钟当时已校准过。",
			"今天是预约日的次日。\n登记日期用今天，时分不变。",
			"背面写着「修第二次了」。"
		],
		"question": "新记录写哪一项？",
		"options": [
			"八日 04:17",
			"九日 04:12",
			"九日 04:17"
		],
		"answer": 2,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [
			"F1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "F1",
		"visible_title": "日历多翻了一页",
		"detail_text": "日历翻过页了。\n把今天的日期写上，时间沿用旧的。\n区分预约日和实际交接日。\n时刻照录最初的电脑便签。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "已填四月九日清晨四点十七分。",
			"branch": "",
			"archive_key": "F2"
		},
		"skill_reward": 0,
		"difficulty_deadline": 100,
		"idle_window": 15,
		"clue_refs": [
			"F2.left",
			"F2.right",
			"F2.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41738
	},
	"F3": {
		"id": "F3",
		"title": "一行能写完吗",
		"hud": "核对报告措辞",
		"body": "写成我能看懂的就行。\n你看这两栏是不是一个意思？",
		"need": "比对交付与应答。选择有凭据的说法。\n归档备注和核验方式随报告带回。",
		"record": "附件　封存报告与传输日志",
		"red": "到站时间不是本人确认时间",
		"after": "报告分别记录了到站与应答。",
		"room": 2,
		"clues": [
			"归档联只说明档案如何显示。\n04 的信袋有到站章。",
			"传输联：目标无应答。\n没有本人签收记录。",
			"一截撕下来的表头写着「本人」。"
		],
		"question": "哪种表述有记录支持？",
		"options": [
			"已到站，未应答",
			"本人已签收",
			"未送达"
		],
		"answer": 0,
		"required_tools": [
			4
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [
			"F1"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "F1",
		"visible_title": "一行能写完吗",
		"detail_text": "写成我能看懂的就行。\n你看这两栏是不是一个意思？\n比对交付与应答。选择有凭据的说法。\n归档备注和核验方式随报告带回。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "报告分别记录了到站与应答。",
			"branch": "",
			"archive_key": "F3"
		},
		"skill_reward": 0,
		"difficulty_deadline": 80,
		"idle_window": 15,
		"clue_refs": [
			"F3.left",
			"F3.right",
			"F3.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41739
	},
	"F4": {
		"id": "F4",
		"title": "最后检查一下",
		"hud": "选择收工方式",
		"body": "最后检查一下，我就不用再开这台\n电脑了。剩下那份你安排吧。",
		"need": "核实三件已收、两件应答的结账单。\n决定工作记录留在哪儿。",
		"record": "账面　应留记录一份",
		"red": "没有待送件，仍有一人未答",
		"after": "结账单已核对。等待安置工作记录。",
		"room": 0,
		"clues": [
			"三件到站，无待送件。\n本地可留一份只读工作副本。",
			"两件应答，一件未答。\n也可把工作记录随工具一起交回。",
			"键盘旁贴着搬家车的号码。"
		],
		"question": "工作记录怎么处理？",
		"options": [
			"本地留副本",
			"交还工作区"
		],
		"answer": -1,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [
			"F2",
			"F3"
		],
		"prerequisites_any": [],
		"branch_group": "",
		"available_after": "F2+F3",
		"visible_title": "最后检查一下",
		"detail_text": "最后检查一下，我就不用再开这台\n电脑了。剩下那份你安排吧。\n核实三件已收、两件应答的结账单。\n决定工作记录留在哪儿。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": -1
		},
		"result_effects": {
			"record": "结账单已核对。等待安置工作记录。",
			"branch": "",
			"archive_key": "F4"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"F4.left",
			"F4.right",
			"F4.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41740
	},
	"F5a": {
		"id": "F5a",
		"title": "桌角的副本",
		"hud": "留存工作记录",
		"body": "好，给下次开机留一份。\n别把临时东西也塞进去。",
		"need": "复制最终工作记录到本地只读格。\n排除临时草稿与借用件。",
		"record": "保留清单　只能留一份",
		"red": "欢迎语末尾多了一个逗号",
		"after": "已留存工作记录。下次见，老朋友。",
		"room": 0,
		"clues": [
			"甲是临时草稿，乙是最终工作记录。\n丙是借来的签收簿。",
			"左格重启清空，右格只读保留。\n临时件不能进右格。",
			"纸角写着「给下一位」。"
		],
		"question": "应该把哪一份放哪儿？",
		"options": [
			"甲放右格",
			"乙放右格",
			"乙放左格"
		],
		"answer": 1,
		"required_tools": [
			1
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [
			"F4"
		],
		"prerequisites_any": [],
		"branch_group": "F5",
		"available_after": "F4",
		"visible_title": "桌角的副本",
		"detail_text": "好，给下次开机留一份。\n别把临时东西也塞进去。\n复制最终工作记录到本地只读格。\n排除临时草稿与借用件。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 1
		},
		"result_effects": {
			"record": "已留存工作记录。下次见，老朋友。",
			"branch": "F5",
			"archive_key": "F5a"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 15,
		"clue_refs": [
			"F5a.left",
			"F5a.right",
			"F5a.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41741
	},
	"F5b": {
		"id": "F5b",
		"title": "交还工作区",
		"hud": "归还借用物",
		"body": "那就把桌子清一下。\n钥匙别落在回收箱里。",
		"need": "移动工作记录和工具到对应格口。\n借用物要和纸件分开。",
		"record": "交还单　工具、工作记录",
		"red": "本次交还不影响章节收藏",
		"after": "工具已交回，记录送入纸件格。",
		"room": 7,
		"clues": [
			"钥匙和借用章都算工具。\n只剩一张纸质工作记录。",
			"蓝格收工具，白格收纸件。\n红格已停用。",
			"柜子深处留着一根旧挂绳。"
		],
		"question": "蓝格与白格各收几件？",
		"options": [
			"一和二",
			"三和零",
			"二和一"
		],
		"answer": 2,
		"required_tools": [
			2
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [
			"F4"
		],
		"prerequisites_any": [],
		"branch_group": "F5",
		"available_after": "F4",
		"visible_title": "交还工作区",
		"detail_text": "那就把桌子清一下。\n钥匙别落在回收箱里。\n移动工作记录和工具到对应格口。\n借用物要和纸件分开。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 2
		},
		"result_effects": {
			"record": "工具已交回，记录送入纸件格。",
			"branch": "F5",
			"archive_key": "F5b"
		},
		"skill_reward": 0,
		"difficulty_deadline": 130,
		"idle_window": 15,
		"clue_refs": [
			"F5b.left",
			"F5b.right",
			"F5b.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41742
	},
	"F6": {
		"id": "F6",
		"title": "下次还找你",
		"hud": "结清工作单",
		"body": "搬家的车已经到了。\n还有没有没送到的？",
		"need": "只核算未到站件数。\n应答状态在另一张表里。",
		"record": "结账　发出三件，到站三件",
		"red": "应答栏一直没有刷新",
		"after": "用户「辛苦了，下次还找你。」",
		"room": 0,
		"clues": [
			"发出两份归档，一份普通件。\n三份各自都有接收章。",
			"每份接收章抵消一件待送。\n未应答的那一件也已到站。",
			"有人从门外取走了最后一只纸箱。"
		],
		"question": "待送件还剩多少？",
		"options": [
			"没有了",
			"一件",
			"三件"
		],
		"answer": 0,
		"required_tools": [
			0
		],
		"reward": 0,
		"chapter": "F",
		"prerequisites_all": [],
		"prerequisites_any": [
			"F5a",
			"F5b"
		],
		"branch_group": "",
		"available_after": "F5a/F5b",
		"visible_title": "下次还找你",
		"detail_text": "搬家的车已经到了。\n还有没有没送到的？\n只核算未到站件数。\n应答状态在另一张表里。",
		"objective_state": {
			"inspect": [
				0,
				1
			],
			"submit_at": 1,
			"answer": 0
		},
		"result_effects": {
			"record": "用户「辛苦了，下次还找你。」",
			"branch": "",
			"archive_key": "F6"
		},
		"skill_reward": 0,
		"difficulty_deadline": 60,
		"idle_window": 0,
		"clue_refs": [
			"F6.left",
			"F6.right",
			"F6.extra"
		],
		"optional": false,
		"retry_policy": "retry_current",
		"variant_seed": 41743
	}
}
