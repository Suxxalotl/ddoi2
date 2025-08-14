extends Control


onready var tween = $Tween
onready var title = $gameOverTitle 
onready var message = $restartMessage
onready var animationPlayer = $AnimationPlayer

func _ready():
	title.modulate.a = 0

func _on_Timer_timeout():
	tween.interpolate_property(title, "modulate", Color(1, 1, 1, 0), Color(1, 1, 1, 1), 2.0, Tween.TRANS_SINE,
	 Tween.EASE_OUT)
	tween.start()
	
	




func _on_Timer2_timeout():
	animationPlayer.play("deathText")

func _physics_process(delta):
	if Input.is_action_pressed("mount"):
		animationPlayer.play("rebirthWhite")
		

func _on_AnimationPlayer_animation_finished(rebirthWhite):
	get_tree().change_scene("res://traiin/introTrain.tscn")
