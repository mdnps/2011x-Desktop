extends State
var frame = 0
var tm = 0
@onready var Walkt: Timer = $Timer
@export var myStateMachine: StateMachine

func _ready() -> void:
	Walkt.connect('timeout', Timeout)

func Loop(delta):
	
	var p : CharacterBody2D = Parent
	tm += abs(p.velocity.x * 0.001) 
	frame += delta * abs(p.velocity.x / 120)
	p.mySprite.frame = 15 + wrapi(round(frame),0,4)
	p.velocity.x = move_toward(p.velocity.x , 0, global.Delta60*12)
	if wrapi(int(tm),0,2) == 1: p.mySprite.frame = 19
	if p.velocity.x == 0:
		Parent.mySprite.frame = 14
		global.PrintTagged(Walkt.time_left, self)
		if Walkt.time_left == 0: Walkt.start()

func Enabled():
	frame = 0
	tm = 0
	#Parent.velocity.x /= 2
	#Parent.mySprite.frame = 15

func Timeout():
	myStateMachine.EnabledState = 2
