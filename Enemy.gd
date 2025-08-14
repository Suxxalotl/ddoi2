extends KinematicBody
var is_alive = true
var health = 50
var max_health = 50
var proct = 0

# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var attack = 23
var run_speed = 8
onready var hitbox = $Hitbox
onready var SAVE_KEY: String = "enemy_" + name
var velocity = Vector2.ZERO
var target = null
func _ready():
	yield(owner, "ready")
	target = owner.fish
func _physics_process(delta):
	if proct == 1:
		velocity = Vector2.ZERO
		if target:
			velocity = (target.transform.origin - transform.origin).normalized() * run_speed
		look_at(target.global_transform.origin, Vector3.UP)
		self.rotate_object_local(Vector3(0,1,0), 1.5)
		velocity = move_and_slide(velocity)

func _process(delta):
	for area in hitbox.get_overlapping_bodies():
		if area.is_in_group("Player"):
			
			proct = 1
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

