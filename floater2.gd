extends KinematicBody

var speed = 5
# Declare member variables here. Examples:
# var a = 2
func ai_get_direction():
	var target_vector = Vector3(rand_range(3, -3), rand_range(0, 0), rand_range(3,-3))
	return target_vector - self.transform.origin

func ai_move():
	var direction = ai_get_direction()
	var motion = direction.normalized() * speed
	move_and_slide(motion)

func _process(delta):
	ai_get_direction()
	ai_move()
