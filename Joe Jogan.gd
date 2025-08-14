extends Area

var proct = 0
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
onready var hitbox = $Area

# Called when the node enters the scene tree for the first time.

func find_and_use_dialogue():
	var dialogue_player = get_node_or_null("canvaslayer")
	if dialogue_player:
		dialogue_player.play()
func _input(event):
	if event.is_action_pressed("mount") and len(get_overlapping_bodies()) > 0 and proct == 0:
		find_and_use_dialogue()
		print("AAAA")
		proct = 1
	

