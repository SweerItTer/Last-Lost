extends RefCounted

var room: int = 0:
	set(value):
		if room != value:
			carbon = ""
			if room == 3:
				cancel_transfer()
		room = value
var stage: int = 0
var tool: int = 0
var files := {
	"信封": "门禁记录  03:17  有人进入",
	"原稿": "门禁记录  03:17  有人进入",
	"文件柜": "访客登记  林秋  03:17"
}
var buffer := ""
var time_left := 0.0
var boosted := false
var expired := false
var carbon := ""
var brass := false
var mark := ""

const OBJECTS := [
	["来信桌", "电脑", "盆栽"],
	["原稿", "复印机", "纸箱"],
	["文件柜", "封存箱", "碎纸机"],
	["发送机", "接收机", "时钟"],
	["登录缓存", "门铃缩略图", "索引残片"],
	["回收记录", "未发出的信", "备份盘"]
]

func cancel_transfer() -> void:
	if time_left > 0.0:
		buffer = ""
	time_left = 0.0
	expired = false
	boosted = false

func equip(i: int) -> bool:
	if room >= 4 or i < 0 or i > mini(stage, 3):
		return false
	if tool == 3 and i != 3:
		cancel_transfer()
	if i != 2:
		carbon = ""
	tool = i
	return true

func can_right() -> bool:
	return room == 4 or (room < 3 and stage > room)

func label(id: int) -> String:
	return OBJECTS[room][id]

func tick(delta: float, sprinting: bool):
	if time_left <= 0.0:
		return
	time_left = maxf(0.0, time_left - delta)
	if sprinting and room == 3 and tool == 3:
		boosted = true
	if time_left == 0.0:
		expired = true
		buffer = ""

func todo() -> String:
	if room >= 4:
		return ""
	match stage:
		0:
			return "用户「帮我记下时间」读来信，写入电脑" if buffer.is_empty() else "用户「只要时间」写入电脑"
		1:
			return "用户「照着做一份」印刷室 · cp 原稿到复印机"
		2:
			return "用户「收好，别留两份」档案室 · mv 登记到封存箱"
		3:
			return "用户「继续」传输室 · 发送后按住 Shift 到接收机"
	return "用户已下线  ·  全部交付"

func status() -> String:
	if room >= 4:
		return ""
	if time_left > 0.0:
		return "传输中  %.1f 秒  ·  Shift 加速" % time_left
	if expired:
		return "传输超时  ·  回发送机重试"
	if not carbon.is_empty():
		return "暂存  ·  登记副本"
	if not buffer.is_empty():
		return ["已读取  ·  03:17", "携带  ·  原稿副本", "携带  ·  访客登记"][stage]
	return ["待命", "cp 已授权", "mv 已授权", "加速已授权", "交付完成"][stage]

func finish() -> String:
	stage += 1
	tool = mini(stage, 3)
	buffer = ""
	carbon = ""
	expired = false
	time_left = 0.0
	return ["", "时间已写入  ·  获得 cp，印刷室已开", "已印一份  ·  获得 mv，档案室已开", "登记已封存  ·  获得加速，传输室已开", "送达。用户「辛苦了，下次还找你。」"][stage]

func act(id: int) -> String:
	if room >= 4:
		return [
			["03:16  用户离线。03:17  远程登录。", "画面里，林秋在门内按着开门键。", "同一条记录，改过十七次。"],
			["删除于 03:18  ·  报警回执", "「你能看见吗？我出不去了。」", "最后修改人  ·  本机助手"]
		][room - 4][id]
	if room == 2 and stage >= 3:
		if id == 1 and tool == 1:
			carbon = files["封存箱"]
			return "复写纸上压出了另一个名字。"
		if id == 2 and tool == 2 and not carbon.is_empty():
			files["缓存"] = carbon
			carbon = ""
			room = 4
			tool = 0
			time_left = 0.0
			expired = false
			buffer = ""
			return "纸屑从进纸口里升了起来。"
	carbon = ""
	if id == 2:
		if room==1 and not brass:
			brass=true
			return "纸箱夹层里有把铜钥匙。挂牌写着「封存」。"
		return ["叶片上落着打印纸的白灰。", "包装箱上写着「门禁维修」。", "碎纸机里只剩一截签名。", "秒针总在 03:17 停一下。"][room]
	if tool==1 and room<stage:
		mark=label(id)
		return "已复制标签  ·  "+mark
	if tool==2 and mark!="" and room<stage:
		files[label(id)+"标签"]=mark
		mark=""
		return "标签移至  ·  "+label(id)
	if tool==0 and files.has(label(id)+"标签"):
		return "附签  ·  "+str(files[label(id)+"标签"])
	match room:
		0:
			if id == 0:
				if stage == 0:
					buffer = "03:17"
				return files["信封"]
			if stage > 0:
				return "便签  ·  " + str(files["便签"])
			if buffer.is_empty():
				return "便签空着。来信桌上有封信。"
			files["便签"] = buffer
			return finish()
		1:
			if stage > 1:
				return "原稿仍在。墨迹还没干。" if id == 0 else "副本  ·  " + str(files["副本"])
			if stage != 1 or tool != 1:
				return "需要装备 cp"
			if id == 0:
				buffer = files["原稿"]
				return "已复制，原稿留在桌上。"
			if buffer.is_empty():
				return "复印机等着原稿。"
			files["副本"] = buffer
			return finish()
		2:
			if stage > 2:
				return "空柜。抽屉底部有个手印。" if id == 0 else "封条完好。"
			if stage != 2 or tool != 2:
				return "需要装备 mv"
			if id == 0:
				if not buffer.is_empty():
					files["文件柜"]=buffer
					buffer=""
					return "登记已放回原位。"
				buffer = files["文件柜"]
				files.erase("文件柜")
				return "已取出  ·  " + buffer
			if buffer.is_empty():
				return "封存箱空着。"
			if not brass: return "柜子上锁了。钥匙退回了印刷室的包装箱。"
			files["封存箱"] = buffer
			return finish()
		3:
			if stage == 4:
				return "队列已清空。" if id == 0 else "回执  ·  03:17  无人进入"
			if stage != 3 or tool != 3:
				return "需要装备加速"
			if id == 0:
				buffer = "03:17  无人进入"
				expired = false
				time_left = 2.4
				boosted = false
				return "按住 Shift 跑到接收机！"
			if time_left <= 0.0:
				return "等待发送机传入。"
			if not boosted:
				return "需要 Shift 加速传输"
			files["回执"] = buffer
			return finish()
	return ""


