extends Node2D
var room=0
var unlocked=false
const A=preload("res://paper.png")
const B=preload("res://radio.png")
var rooms=[preload("res://study.png"),A,A,B,B,preload("res://bin.png")]
func _draw():
	draw_rect(Rect2(0,0,640,400),Color("100e18"))
	var tex=rooms[room]
	var h=tex.get_height() if room in [0,5] else tex.get_height()/2
	var top=h if room in [2,4] else 0
	draw_texture_rect_region(tex,Rect2(39,32,562,336),Rect2(0,top,tex.get_width(),h))
	if room==5:
		draw_texture_rect_region(B,Rect2(42,200,556,50),Rect2(20,B.get_height()*0.79,B.get_width()-40,65),Color("ae506b"))
	for x in [26,593]:
		if (x==26 and room in [0,4]) or (x==593 and room in [3,5]): continue
		var door=preload("res://tiles/open.png") if unlocked or x==26 else preload("res://tiles/closed.png")
		draw_texture_rect(door,Rect2(x-4,186,29,78),false)
