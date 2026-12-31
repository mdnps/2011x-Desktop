extends State
var i = 0
var mySide = 0
var Tilt = false

func Enabled():
	var p = Parent
	p.velocity = Vector2.ZERO
	mySide = p.mySide
	p.mySprite.flip_h = mySide == -1

func Loop(delta):
	var p = Parent
	if Tilt: p.mySprite.offset.x *= -.7
	else: p.mySprite.offset.x = .5
	i += delta
	if i >= 1.75:
		Tilt = true
		p.velocity.x += mySide
	else: 
		Tilt = false
		p.velocity.x = 0
	if i >= 2: i = 0
	
	
	
	get_viewport().warp_mouse(
	Vector2(128 + (32*mySide) ,128)) 

func Disabled():
	var p = Parent
	p.mySprite.offset.x = 0
