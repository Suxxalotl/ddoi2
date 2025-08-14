extends Spatial


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var texture = preload("res://noise.png")

var image = texture.get_data()

func _ready():
	$AnimationPlayer.play("floating")
	yield(texture, "changed")
