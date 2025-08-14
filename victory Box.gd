extends Area

onready var audio = $AudioStreamPlayer

signal bossKill

func _on_victory_Box_body_entered(body):
	if body.name == "bossi":
		audio.play()
		emit_signal("bossKill")


func _on_AudioStreamPlayer_finished():
	get_tree().change_scene("res://victoryScreen.tscn")
