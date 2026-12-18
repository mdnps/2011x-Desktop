extends State
var f = 1
var frames = 0
var a = 0
var x = 0
@export var myStateMachine: StateMachine

func Enabled():
	x = 0
	a = 0
	frames = 0
	f = 1

func Loop(delta):
	a = wrap(a, 0,8)
	frames += delta
	if frames > 2: input211()
	frames = wrap(frames, 0, 2)
	var p = Parent
	if x != 0:

		Parent.mySprite.frame = 20 + floor(a)
		a += delta * 6
		f = x
	else:
		Parent.mySprite.frame = 14
		a = 0
	p.velocity.x += x * 12
	if abs(p.velocity.x) > 300: p.velocity.x = 300 * sign(p.velocity.x)
	if sign(p.velocity.x) != x:
		p.velocity.x =move_toward(p.velocity.x, x, global.Delta60 * 40)
	
	p.mySprite.flip_h = sign(f) == -1

func input211():
	x = 0
	if randi_range(0,2) == 0: x = 1
	if randi_range(0,3) == 0: x = -1
