extends CanvasLayer
class_name GlobalGameOverlay
var vInfo = null
var debugInfo : Array[String]
var Version: String
@onready var vLabel: Label = $Version
@onready var debugLabel: Label = $debugtext

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	debugInfo.resize(51)
	debugInfo.fill('')
	vInfo = Engine.get_version_info()
	Version = str(vInfo.major) + '.' + str(vInfo.minor)
	vLabel.text += Version


func _process(_delta: float) -> void:
	debugInfo[debugInfo.size()-1] = str(get_last_in_array(debugInfo, 1))
	debugLabel.text = str(debugInfo)

func get_last_in_array(myArray : Array, Exclude : int):
	var last_item : int
	for i in myArray.size() - Exclude:
		if myArray[i] != '': last_item = i 
	return last_item
