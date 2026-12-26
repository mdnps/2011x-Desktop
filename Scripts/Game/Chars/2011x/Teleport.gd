extends State
var i = 0
@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.connect('timeout', Timeout)

func Enabled():
	var p = Parent
	p.velocity =  Vector2.ZERO
	p.position = p.MousePos
	p.position.x -= p.mySide * 100
	p.mySprite.frame = 11
	timer.start()

func Loop(delta):
	var p = Parent
	i += delta
	if i > 0.05:
		p.modulate.a *= -1
		i = 0


func Timeout():
	var p = Parent
	if !enabled: return
	p.modulate.a = 1
	p.myStateMachine.EnabledState = 0
	p.myStateMachine.update()
	
