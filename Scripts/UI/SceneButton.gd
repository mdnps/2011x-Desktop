extends Button
@export var tag : String = 'Button'
@export var TargetScene : PackedScene
var startpos : Vector2
var target : Vector2

func _ready():
	target = startpos
	startpos = position
	connect('pressed', Pressed)
	connect('mouse_entered', Hover)
	connect('mouse_exited', HoverExit)
	connect('focus_entered', Hover)
	connect('focus_exited', HoverExit)

func Pressed():
	if tag == 'Start' && global.PlayerDevices.size() == 0: return
	if TargetScene != null: get_tree().change_scene_to_packed(TargetScene)

func Hover():
	target.x = startpos.x + 50

func HoverExit():
	target.x = startpos.x

func _process(_delta: float) -> void:
	position.x = move_toward(position.x ,target.x, 1)
