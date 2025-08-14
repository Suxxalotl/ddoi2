extends KinematicBody


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var direction 
onready var cuber = $Jake
# Called when the node enters the scene tree for the first time.
func _process(delta):
	
	look_at($Jake.global_transform.origin, Vector3.UP)

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
