extends State
var facing = 1
var frames = 0
var frames2 = 0
var frame_offset = 0
var x_axis = 0
@export var myStateMachine: StateMachine

func Enabled():
	x_axis = 0
	frame_offset = 0
	frames = 0
	frames2 = 0
	facing = 1

func Loop(delta):
	frame_offset = wrap(frame_offset, 0,8)
	frames2 += delta
	frames += delta
	if frames > 2: input211()
	frames2 = wrap(frames2, 0, 4)
	frames = wrap(frames, 0, 2)
	var p = Parent
	if x_axis != 0:

		Parent.mySprite.frame = 20 + floor(frame_offset)
		frame_offset += delta * 6
		facing = x_axis
	else:
		Parent.mySprite.frame = 14
		frame_offset = 0
	p.velocity.x += x_axis * 12
	if abs(p.velocity.x) > 300: p.velocity.x = 300 * sign(p.velocity.x)
	if sign(p.velocity.x) != x_axis:
		p.velocity.x =move_toward(p.velocity.x, x_axis, global.Delta60 * 40)
	
	p.mySprite.flip_h = facing == -1

func input211():
	if enabled:
		x_axis = 0
		if randi_range(0,1) == 0: x_axis = 1
		if randi_range(0,3) == 0: x_axis = -1
		if abs(Parent.Diff.x) < 128 && abs(Parent.Diff.y) < 128 && randi_range(0,1) == 0: myStateMachine.EnabledState = 4
		
		myStateMachine.update()
