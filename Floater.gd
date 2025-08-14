extends KinematicBody

enum {
	IDLE,
	WANDER
}

var velocity = Vector3.ZERO
var state = IDLE

const ACCELERATION = 300
const MAX_SPEED = 50
const TOLERANCE = 4.0

onready var start_position = transform.origin
onready var target_position = transform.origin

func update_target_position():
	var target_vector = Vector3(rand_range(-3, 3), 1, rand_range(-3,3))
	target_position = start_position + target_vector
	
func is_at_target_position(): 
	# Stop moving when at target +/- tolerance
	return (target_position - transform.origin).length() < TOLERANCE

func _physics_process(delta):
	match state:
		IDLE:
			state = WANDER
			# Maybe wait for X seconds with a timer before moving on
			update_target_position()

		WANDER:
			print(target_position)
			accelerate_to_point(target_position, ACCELERATION * delta)
			

	
				

	velocity = move_and_slide(velocity)

func accelerate_to_point(point, acceleration_scalar):
	var direction = (point - transform.origin).normalized()
	var acceleration_vector = direction * acceleration_scalar
	accelerate(acceleration_vector)

func accelerate(acceleration_vector):
	velocity += acceleration_vector
	velocity = velocity.posmod(MAX_SPEED)
