extends StaticBody
signal deadfish
var health = 1
onready var _timer = $Timer


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var tabs = 0
signal oncetry
var timer
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _process(delta):
	if health <= 0:
		
		emit_signal("oncetry")
		
		queue_free()


func _on_StaticBody_oncetry():
	tabs +=1
	if tabs == 1:
		_timer.start()
		emit_signal("deadfish")
		
