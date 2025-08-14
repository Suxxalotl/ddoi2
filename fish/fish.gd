extends MeshInstance

signal grab
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
onready var hitbox = $Hitbox

# Called when the node enters the scene tree for the first time.
func _ready():
	visible = true

func _physics_process(delta):
		for body in hitbox.get_overlapping_bodies():
			if body.is_in_group("Player"):
				emit_signal("grab")
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass





	



func _on_Timer_timeout():
	print("working")
	visible = false
