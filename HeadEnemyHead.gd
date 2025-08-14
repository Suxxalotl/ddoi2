extends KinematicBody


var health = 50
# Declare member variables here. Examples:
# var a = 2
# var b = "text"

var run_speed = 3


var target = null
func _ready():
	yield(owner, "ready")
	target = owner.player
func _physics_process(delta):
	look_at(target.get_global_position().origin, Vector3(0,1,0))
