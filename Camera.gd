extends Camera

export(float, 0.1, 1) var mouse_sensitivity : float = 0.3
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export(float, -70, 0) var min_pitch : float = -30
export(float, 0, 70) var max_pitch : float = 30
onready var camera_pivot = self
func _input(event):

	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * mouse_sensitivity
		camera_pivot.rotation_degrees.x -= event.relative.y * mouse_sensitivity
		camera_pivot.rotation_degrees.x = clamp(camera_pivot.rotation_degrees.x, min_pitch, max_pitch)
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func _process(delta):
	
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
