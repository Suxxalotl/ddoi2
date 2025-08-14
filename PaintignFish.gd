extends Spatial

onready var hitboxpainting = $Area
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
func _physics_process(delta):
		for body in hitboxpainting.get_overlapping_bodies():
			if body.is_in_group("Player"):
				if Input.is_action_just_pressed("mount"):
					get_tree().change_scene("res://Map.tscn")
