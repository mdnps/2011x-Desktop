extends Node2D
class_name StateMachine

@export var Parent: Node
@export var States: Array[State]
@export var EnabledState: int = 0

func update():
	UpdateState(EnabledState, States)

func UpdateState(enabled: int, states: Array[State]):

	for i in states.size():
		if i == enabled: states[i].enabled = true
		else: states[i].enabled = false
