extends Node2D
class_name State
@export var Parent: Node2D
@export var enabled: bool = false
var le = false

func _ready() -> void:
	if Parent == null: Parent = get_parent()

func _process(delta: float) -> void:
	if Parent == null:
		global.PrintTagged('NULL PARENT', self)
		return

	if le != enabled: Switch()
	le = enabled
	if enabled: Loop(delta)
	else: DisabledLoop(delta)

func Loop(_delta):
	#in your state script, replace this
	pass

func DisabledLoop(_delta):
	#in your state script, replace this
	pass

func Switch():
	global.PrintTagged(enabled, self)
	if enabled: Enabled()
	else: Disabled()

func Enabled():
	#in your state script, replace this
	pass

func Disabled():
	#in your state script, replace this
	pass
