extends Node2D
class_name GlobalVariables
var Delta60
signal Gameloop(delta : float, order : int)

func PrintTagged(PrintString: Variant, PrintNode : Node):
	print(
	PrintNode.name + ': ' + str(PrintString) + "\n ____________________________________________"
	)

func _process(_delta: float) -> void:
	Delta60 = get_process_delta_time()*60.0
	Gameloop.emit(Delta60, 0)
	Gameloop.emit(Delta60, 1)
	Gameloop.emit(Delta60, 2)
	Gameloop.emit(Delta60, 3)

func RepositionWindow(window_position : Vector2, size : int = 128 ):
	get_window().mouse_passthrough = true
	get_window().always_on_top = true
	get_window().size = Vector2i(size, size)
	get_window().content_scale_size = get_window().size
	get_window().position = window_position
