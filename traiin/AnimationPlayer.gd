extends AnimationPlayer





func _on_Start_Menu_gameStart():
	play("gameStart")


func _on_AnimationPlayer_animation_finished(gameStart):
	get_tree().change_scene("res://Map.tscn")
