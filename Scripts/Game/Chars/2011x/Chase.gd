extends State
var Frame = 0.01
@export var cSize = 64
@export var myStateMachine: StateMachine
var side_offset = 32
var offset = Vector2(128, 128)

func Loop(Delta):
	var p = Parent

	#check if inside range for mouse grabbing
	if abs(p.Diff.x) < cSize && abs(p.Diff.y) < cSize:
		get_viewport().warp_mouse(
			Vector2(offset.x + side_offset * p.mySide ,offset.y)
			) 
		#change state to spinning state
		myStateMachine.EnabledState = 1
	SpriteSetup()
	Frame += Delta * 1.2
	if Frame > 2.1: Frame += Delta * 1.5
	p.velocity.x += p.mySide * global.Delta60 * 20
	#get if velocity sign is equal to p.mySide, and if not turn fast
	if sign(p.velocity.x) != p.mySide:
		p.mySprite.frame = 10
		p.velocity.x += p.mySide * global.Delta60 * 45
	p.position.y = lerp(p.position.y,p.MousePos.y,Delta*2)

func SpriteSetup():
	var p = Parent
	if Frame >= 9 : Frame = 8
	p.mySprite.frame = round(Frame)
	p.mySprite.flip_h = p.mySide == -1
