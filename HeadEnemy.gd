extends KinematicBody
var is_alive = true
var setter_and_getter setget setFunction, getFunction
var health = 100 setget setFunction
# Declare member variables here. Examples:
# var a = 2
var max_health = 100
onready var SAVE_KEY: String = "enemy_" + name
var run_speed = 4
var attack = 23
var velocity = Vector2.ZERO
var target = null
onready var head = $Head
func _ready():
	yield(owner, "ready")
	target = owner.fish
# var b = "text"
func setFunction(param1):
	print(health)
	health = param1
	velocity = Vector2.ZERO
	if target:
		
		velocity = (target.transform.origin - transform.origin).normalized() * 200
		head.look_at(target.global_transform.origin, Vector3(0,1,1))
	velocity = move_and_slide(-velocity)
	velocity = 0
	var t = $Timer
	t.start()
	t.set_wait_time(3)
	if t.wait_time != 0:
		for n in 100000:
			velocity  = 0
			

	
	

func getFunction():
	
	return health
func _physics_process(delta):
	
	velocity = Vector2.ZERO
	if target:
		
		velocity = (target.transform.origin - transform.origin).normalized() * run_speed
		head.look_at(target.global_transform.origin, Vector3(0,1,1))
	velocity = move_and_slide(velocity)
	
func _process(delta):
	
	
	if is_alive == false:
		queue_free()
	if health <= 0:
		is_alive = false

func save(save_game: Resource):
	save_game.data[SAVE_KEY] = {
		"filename" : get_filename(),
		"parent" : get_parent().get_path(),
		"pos_x" : transform.basis.x, # Vector2 is not supported by JSON
		"pos_y" : transform.basis.y,
		"attack" : attack,

		"current_health" : health,
		"max_health" : max_health,
		"is_alive" : is_alive,
	}


func load(save_game: Resource):
	var data: Dictionary = save_game.data[SAVE_KEY]
	transform.basis.x = data["pos_x"] # Vector2 is not supported by JSON
	transform.basis.y = data["pos_y"]
	attack = data["attack"]

	health = data["current_health"]
	max_health = data["max_health"]
	is_alive = data["is_alive"]
func _on_Timer_timeout():
	-velocity
