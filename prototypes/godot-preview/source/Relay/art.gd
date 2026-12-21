extends Node2D
var room=0
var variant=""
var unlocked=false
var tex={}
var preview=false
const ITEMS=[["mail","pc","pot"],["draft","copy","box"],["cabinet","safe","shred"],["radio","pc","clock"],["mail","draft","clock"],["cabinet","small","box"],["radio","server","box"],["draft","ticket","mail"],["radio","pc","clock"],["draft","safe","copy"],["tea","mail","clock"],["tape","box","mail"],["draft","pc","shred"]]
const X=[[148,466,312],[130,485,369],[99,504,269],[158,474,352],[145,490,265],[102,445,350],[203,491,300],[120,410,245],[125,486,320],[142,455,351],[134,458,311],[146,412,285],[231,505,370]]
const TINT=["fff5ed","fff5d3","e5cad1","c9bddf","f2f1cc","d6bfca","c1d9d5","ffe6bb","8097ac","9b8095","debfa1","948198","6c859b"]
func _ready():
	for name in ["shelf","calendar","stone","small","server","ticket","tea","tape","door","floor","wall","window","bed","sofa","mail","pc","copy","draft","cabinet","safe","radio","box","clock","pot","shred"]:
		tex[name]=load("res://pixels/"+name+".png")
func rect(x,y,w,h,c):
	draw_rect(Rect2(x,y,w,h),Color(c))
func sprite(name,x,y,s=2,shadow=true):
	var size=tex[name].get_size()*s
	if shadow:
		draw_colored_polygon(PackedVector2Array([Vector2(x-size.x/2,y-14),Vector2(x+size.x/2,y-14),Vector2(x+size.x/2+18,y+7),Vector2(x-size.x/2+15,y+7)]),Color("63274749"))
	draw_texture_rect(tex[name],Rect2(Vector2(x-size.x/2,y)-size*Vector2.DOWN,size),false)
func front():
	sprite(ITEMS[room][2],X[room][2],358)
func _draw():
	if room in [4,6,7,9,12]:
		for i in 8:
			for j in 4:sprite("stone",40+80*i,198+80*j,2,false)
	else:
		for i in 4:
			for j in 4: sprite("floor",80+160*i,197+80*j,2,false)
	for i in 10: sprite("wall",32+i*64,128,2,false)
	var wx=[313,355,246,304,320,330,334,277,310,327,320,310,352][room]
	if room in [8,12]:sprite("window",wx,111,2,false)
	if room==4:sprite("calendar",300,100,1,false)
	if room in [5,9]:sprite("shelf",291,155)
	if room not in [4,5,6,8,9,11,12]:
		sprite("window",wx,111,2,false)
		draw_colored_polygon(PackedVector2Array([Vector2(wx-52,128),Vector2(wx+56,128),Vector2(wx-118,400),Vector2(wx-239,400)]),Color("fff4ae38"))
		for i in 2:
			for j in 2:
				var a=Vector2(wx-44+50*i-33*j,140+54*j)
				draw_colored_polygon(PackedVector2Array([a,a+Vector2(43,0),a+Vector2(14,46),a+Vector2(-29,46)]),Color("fff8b964"))
	if room<4:
		var rx=[223,262,120,250][room]
		rect(rx,265,224,110,"af565d")
		rect(rx+4,269,216,102,"f9ba8b")
		rect(rx+8,273,208,94,"dc7470")
	for i in 2:
		sprite(ITEMS[room][i],X[room][i],164)
	if room==0:
		sprite("bed",566,399)
		sprite("sofa",95,383)
	elif room==1: sprite("shelf",88,385)
	elif room==2: sprite("box",496,362)
	elif room==3: sprite("sofa",100,383)
	elif room==4: sprite("cabinet",560,359)
	elif room in [5,10]: sprite("bed",552,399)
	elif room==6: sprite("copy",105,380)
	elif room==7: sprite("box",530,367)
	elif room==11: sprite("sofa",117,380)
	for x in [0,640]:
		if (x==0 and room in [0,8]) or (x==640 and room in [7,12]):continue
		if x==640 and not unlocked:sprite("door",617,226,2,false)
		else:
			rect(x-38,160,76,96,"4b293c")
			rect(x-32,169,64,81,"7e4649")
			for i in 5: rect(x-32,175+i*16,64,2,"ab6b5c")
	if variant!="" and room==2:
		sprite("draft",227,161,1)
		if variant=="C5a":sprite("draft",254,163,1)
	if room==10:sprite("sofa",106,365)
	if preview: front()
	self_modulate=Color(TINT[room])
