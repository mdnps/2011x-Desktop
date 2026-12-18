extends CharacterBody2D
@export var mySprite: Sprite2D
@export var myStateMachine: StateMachine
@export var Camera: Camera2D
var myState: int = 0
var mySide: int = 1
var Diff : Vector2
var MousePos : Vector2

func _process(_delta: float) -> void:
	# :)
	MousePos = get_global_mouse_position()
	Diff = MousePos - position
	mySide = sign(Diff.x)
	position.x = wrap(position.x, -200, 2120)
	move_and_slide()
	DefineState()
	Reposition()


func Reposition():
	global.RepositionWindow(position, 64 * round(mySprite.scale.x))

func DefineState():
	myStateMachine.update()
