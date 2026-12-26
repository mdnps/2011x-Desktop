extends State
var Frame = 0
@export var cSize = 64
@export var myStateMachine: StateMachine
@export var MouseT: Timer
var side_offset
var offset
var with_mouse

func _ready() -> void:
	MouseT.connect('timeout',Timeout)

func Enabled():
	Frame = 0
	MouseT.stop()
	side_offset = 64
	offset = Vector2(128, 128)
	with_mouse = false

func Loop(Delta):
	var p = Parent

	#check if inside range for mouse grabbing
	if abs(p.Diff.x) < cSize && abs(p.Diff.y) < cSize:
		if !with_mouse: MouseT.start()
		with_mouse = true
	if with_mouse:
		get_viewport().warp_mouse(
		Vector2(offset.x + side_offset * p.mySide ,offset.y)
		) 
	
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

func Timeout():
	if enabled:
		myStateMachine.EnabledState = 1
