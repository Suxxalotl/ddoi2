extends Control

onready var tween = $Tween
onready var title = $title
onready var startButton = $startButton

signal gameStart


func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

#Tween interpolates properties.
#I use tween here to smooth out the transition of the intro
func _on_TextureButton_pressed():
	
	tween.interpolate_property(startButton, "rect_scale", startButton.get_scale(), startButton.get_scale()*4, 1.0,
	 Tween.TRANS_SINE, Tween.EASE_IN)
	
	tween.interpolate_property(startButton, "modulate", Color(1, 1, 1, 1), Color(1, 1, 1, 0),
	 1.0, Tween.TRANS_SINE, Tween.EASE_IN)
	
	
	
	
	tween.interpolate_property(title, "rect_scale", title.get_scale(), title.get_scale()*4, 1.0,
	 Tween.TRANS_SINE, Tween.EASE_IN)
	
	tween.interpolate_property(title, "modulate", Color(1, 1, 1, 1), Color(1, 1, 1, 0),
	 1.0, Tween.TRANS_SINE, Tween.EASE_IN)
	
	tween.start()
	
	emit_signal("gameStart")
