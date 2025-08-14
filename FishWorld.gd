extends Spatial

onready var fish = $Spatial
onready var unheadedfish = $Fishman
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimationPlayer.play("Fiswh")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_StaticBody_deadfish():
	$AnimationPlayer.stop(false)
