extends RefCounted

# Each late observation requires an actual completed job or a visited object.
const DETAILS = [
	{"name":"沙发","first":"靠垫底下有一张超市小票。\n茉莉花茶，退货。","late":"小票背面用铅笔记着：\n「小茶不喝茶。下回买汽水。」"},
	{"name":"书架","first":"一排装订样本，从薄到厚。\n最薄的那本夹着张车票。","late":"车票背面有半朵蓝花。\n和刚拼好的骑缝印正好合上。"},
	{"name":"纸箱","first":"箱子上写着「留到本人来取」。\n盖子只搭着，没封。","late":"两张不同颜色的登记联夹在箱盖上。\n便签写着「等她来，再问一遍」。"},
	{"name":"沙发","first":"坐垫陷下去一小块。\n扶手上摊着一本班车时刻表。","late":"时刻表夹着一张核验纸。\n第二页那朵花，这次印清楚了。"},
	{"name":"抽屉柜","first":"抽屉很浅，刚好能放下几封信。\n有一封没贴邮票。","late":"没贴邮票的信里只有一张月历。\n八号的格子被橡皮擦薄了。"},
	{"name":"床","first":"床单洗得很软，边角缝过。\n枕边有半包话梅。","late":"话梅袋下面压着一张字条。\n「车上容易晕，回家路上含一颗。」"},
	{"name":"机器","first":"机壳上贴着一条胶布。\n「别拍它，等一会儿就好。」","late":"台灯亮起时，机壳里也亮了一小块。\n有人用针在胶布上扎了个星星。"},
	{"name":"包裹","first":"纸绳打了个活结。\n里面的杯子轻轻碰了一下。","late":"两只杯子都到了。\n收件人那栏只有一圈浅浅的水印。"},
	{"name":"旧窗","first":"窗台上有两道平行的白印。\n像是常有人把椅子拖到这儿。","late":"窗上的倒影停在 04:17。\n玻璃上有一小块刚擦过的地方。"},
	{"name":"书架","first":"薄册子都按月份排好了。\n四月那本缺了封面。","late":"书脊里塞着一张折起来的纸。\n把它展开，刚好补上签名栏的缺口。"},
	{"name":"床","first":"被子叠了一半。\n一件外套搭在床尾，口袋鼓鼓的。","late":"外套口袋里也有一包话梅。\n袋口折了两道，留着上车再吃。"},
	{"name":"沙发","first":"坐垫缝里卡着一颗录音键。\n红漆只剩下边缘一圈。","late":"坐在这里，听得见厨房的水壶。\n门闩响的时候，壶还没停。"},
	{"name":"窗口","first":"窗口很低，刚够递进一只信封。\n台面上有一叠已经盖章的空白纸。","late":"新旧回执叠在一起，印章完全重合。\n只有「无应答」三个字透了出来。"}
]

const EVENTS = ["O1","B4a","C5a","E3a","O4","C3","D4","E4","A1","C5a","O1","O3","O5"]

func look(g) -> String:
	var r: int = g.room
	if r < 0 or r >= DETAILS.size():
		return ""
	var done: Dictionary = g.done
	match r:
		0:
			if done.has("F5a"):
				return "工作副本搁在扶手上。\n第一页留了个角，方便下次翻开。"
			if done.has("F5b"):
				return "扶手上的东西都收走了。\n布面还留着一本簿子的压痕。"
		1:
			if done.has("B4b"):
				return "多出来的乙页粘在书架底下。\n揭开一角，底下还有一张。"
		2:
			if done.has("C5b"):
				return "外面的标签换成了「已迁出」。\n箱盖里面仍写着「留到本人来取」。"
		3:
			if done.has("E3b"):
				return "时刻表背面记着两次短跑。\n从西到东，字越写越斜。"
		8:
			if g.evidence.has([8,2]):
				return DETAILS[r].late.replace("04:17", str(done.get("A1","旧刻度")))
			return DETAILS[r].first
		9:
			if done.has("C5b"):
				return "四月那本的封面夹在五月里。\n纸上写着「仍在」，字朝里折。"
		10:
			if not done.has("O1") and g.evidence.has([10,1]):
				return "口袋里是一张回程车票。\n发车日期折在里面，边角磨白了。"
		11:
			if g.evidence.has([11,1]):
				return "坐垫下面有一页听写。\n「同意」前面，漏掉的两个字补上了。"
		12:
			if not done.has("O5") and done.has("E5"):
				return "窗口里面有三盏绿灯。\n外头只有两张签过字的回条。"
	return DETAILS[r].late if done.has(EVENTS[r]) else DETAILS[r].first

