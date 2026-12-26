extends CharacterBody2D
@export var mySprite: Sprite2D
@export var myStateMachine: StateMachine
@export var Camera: Camera2D
var mySide: int = 1 # side currently facing
var Diff : Vector2
var MousePos : Vector2

func _process(_delta: float) -> void:
	#gets current mouse position
	MousePos = get_global_mouse_position()
	#diference between mouse position and current position
	Diff = MousePos - position
	#get if difference beetwen then is negative / positive
	mySide = sign(Diff.x)
	#pacman esque wrapping
	position.x = wrap(position.x, -200, 1080+800)
	position.y = wrap(position.y, 0, 1080)
	move_and_slide()
	DefineState()
	Reposition()


func Reposition():
	global.RepositionWindow(position, 64 * round(mySprite.scale.x))

func DefineState():
	myStateMachine.update()
