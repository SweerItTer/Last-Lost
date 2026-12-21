extends RefCounted
var errors:Array=[]
const RULES={"version":1,"width":48,"height":64,"anchor":[24,62],"directions":["down","up","right","left"],"actions":["idle","walk","sprint"],"fps":[4,8,12],"frames":4}
const DEFAULTS=[
	{"name":"蓝鲸","id":"whale","texture":preload("res://actors/whale.png")},
	{"name":"大小姐","id":"lady","texture":preload("res://actors/lady.png")},
	{"name":"龙娘","id":"dragon","texture":preload("res://actors/dragon.png")}
]

func scan()->Array:
	errors.clear()
	var items=DEFAULTS.duplicate()
	var base=ProjectSettings.globalize_path("res://").trim_suffix("/").get_base_dir() if OS.has_feature("editor") else OS.get_executable_path().get_base_dir()
	var parent=DirAccess.open(base)
	if parent==null or not parent.dir_exists("skins"): return items
	if parent.is_link("skins"):
		errors.append("皮肤目录不能使用链接")
		return items
	var root=DirAccess.open(base.path_join("skins"))
	if root==null:
		errors.append("皮肤目录无法打开")
		return items
	for folder in root.get_directories():
		if items.size()>=35:
			errors.append("仅载入前 32 个自制外观")
			break
		var item=read_skin(root,folder)
		if item is String: errors.append(folder.left(16)+" · "+item)
		else: items.append(item)
	return items

func read_skin(root:DirAccess,folder:String):
	if folder!=folder.get_file() or folder in [".",".."] or root.is_link(folder): return "不支持链接"
	var path=root.get_current_dir().path_join(folder)
	var dir=DirAccess.open(path)
	if not dir: return "无法打开目录"
	for file in ["manifest.json","sheet.png"]:
		if not dir.file_exists(file) or dir.is_link(file):return "缺少有效 "+file
	var f=FileAccess.open(path.path_join("manifest.json"),FileAccess.READ)
	if not f or f.get_length()>8192:return "清单不可读或过大"
	var data=JSON.parse_string(f.get_as_text())
	if not data is Dictionary or not data.get("name") is String:return "清单或名称无效"
	var title=data.name.strip_edges()
	if title.is_empty() or title.length()>12 or "\n" in title or "\r" in title:return "名称须为单行 1–12 字"
	var schema=JSON.parse_string(JSON.stringify(RULES))
	for key in RULES:
		if data.get(key)!=schema[key]: return key+" 不符合模板"
	var png=FileAccess.open(path.path_join("sheet.png"),FileAccess.READ)
	if not png or png.get_length()>2097152 or png.get_length()<33:return "图片无效或超过 2 MiB"
	png.big_endian=true
	png.seek(16)
	if png.get_32()!=192 or png.get_32()!=768:return "图集尺寸须为 192×768"
	if png.get_8()!=8 or png.get_8()!=6:return "须为 RGBA8 PNG"
	png.seek(0)
	var img=Image.new()
	if img.load_png_from_buffer(png.get_buffer(png.get_length()))!=OK:return "PNG 解码失败"
	for row in 12:
		for col in 4:
			var frame=img.get_region(Rect2i(col*48,row*64,48,64))
			var size=frame.get_used_rect().size
			if size.x<4 or size.y<8 or frame.detect_alpha()==Image.ALPHA_NONE:return "第 %d 行 %d 列缺帧或无透明背景"%[row+1,col+1]
	return {"name":title,"id":"custom/"+folder,"texture":ImageTexture.create_from_image(img)}


