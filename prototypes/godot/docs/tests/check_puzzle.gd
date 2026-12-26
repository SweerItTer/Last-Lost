extends SceneTree
var links=[]
func txt(x,y,s,c,size):
	assert(x>=65 and y<=344 and y-size>=90)
func button(x,y,w,label,id):
	assert(x>=80 and x+w<=575 and y>=109 and y+7<=344)
	assert(id.begins_with("pz"))
	assert(id not in links)
	links.append(id)
func box(x,y,w,h,c):
	assert(x>=65 and x+w<=575 and y>=90 and y+h<=344)
func _initialize():
	var p=load("res://puzzle.gd").new()
	var wrong={
		"O1":["pz1","pz0","pz2"],
		"O2":["pz1","pz2"],
		"O3":["pz2","pz0","pz1"],
		"O4":["pz0","pz2","pz1","pz3"],
		"O5":["pz1","pz2","pz7"],
		"B6":["pz0","pz2","pz4"],
		"C2":["pz0","pz3","pz4"],
		"F3":["pz0","pz4","pz6"]}
	assert(p.IDS.size()==p.SOLUTIONS.size())
	for t in p.IDS:
		if wrong.has(t):
			p.start(t)
			for bad in wrong[t]: assert(not p.click(bad))
			assert(not p.click("pzok"))
			assert(p.alert and p.note!="")
		p.start(t)
		assert(not p.click("pzok"))
		assert(not p.click("pzhelp"))
		assert(not p.click("pzclear"))
		for a in p.SOLUTIONS[t]:
			links.clear()
			p.draw(self)
			assert(a in links)
			assert(p.click(a)==(a=="pzok"))
		assert(not p.click("pzok"))
		print("PASS ",t)
	p.start("O3")
	var first=p._mix()
	p.click("pz0")
	p.click("pz1")
	var second=p._mix()
	assert(first.data!=second.data)
	assert(first.data.decode_s16(2*5400)!=0)
	assert(second.data.decode_s16(2*5400)==0)
	assert(second.data.decode_s16(2*10600)!=0)
	assert(second.data.decode_s16(2*11820)!=0)
	print("PASS door and kettle waveforms")
	quit()

