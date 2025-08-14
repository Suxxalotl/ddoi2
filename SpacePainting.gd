extends Spatial

onready var hitbox = $Area
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
func _physics_process(delta):
		for body in hitbox.get_overlapping_bodies():
			if body.is_in_group("Player"):
				if Input.is_action_pressed("mount"):
					print("aaa")
					get_tree().change_scene("res://Spider/Space.tscn")
					
