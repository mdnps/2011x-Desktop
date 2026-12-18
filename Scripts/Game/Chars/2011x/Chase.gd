extends State
var Frame = 0.01
@export var cSize = 64
@export var myStateMachine: StateMachine

func Loop(Delta):
	var p = Parent
	var ost = 32
	var off = Vector2(128, 128)
	if abs(p.Diff.x) < cSize && abs(p.Diff.y) < cSize:
		get_viewport().warp_mouse(Vector2(off.x + ost * p.mySide ,off.y)) 
		myStateMachine.EnabledState = 1
	Frame += Delta * 1.2
	if Frame > 2.1: Frame += Delta * 1.5
	p.velocity.x += p.mySide * global.Delta60 * 20
	if sign(p.velocity.x) != p.mySide:
		p.velocity.x += p.mySide * global.Delta60 * 45
	p.position.y = lerp(p.position.y,p.MousePos.y,Delta*2)

	if Frame >= 9 : Frame = 8
	p.mySprite.frame = round(Frame)
	p.mySprite.flip_h = p.mySide == -1
	if sign(p.velocity.x) != p.mySide: p.mySprite.frame = 10
