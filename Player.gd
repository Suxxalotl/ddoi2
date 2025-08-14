extends KinematicBody
var a = 0
var melee_damage = 15
var fish = null

var health = 100
export var speed : float = 7
export var acceleration : float = 10
export var air_acceleration : float = 5
export var gravity : float = 0.98
export var max_terminal_velocity : float = 25
export var jump_power : float = 20
var timespressed = 0
export(float, 0.1, 1) var mouse_sensitivity : float = 0.3
export(float, -90, 0) var min_pitch : float = -90
export(float, 0, 90) var max_pitch : float = 90
var mount = 0
var velocity : Vector3
var y_velocity : float
onready var killbox = $Area
onready var camera_pivot = $CameraPivot
onready var camera = $CameraPivot/Camera
onready var melee_anim = $AnimationPlayer
onready var hitbox = $CameraPivot/Camera/Hitbox
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
func melee():
	if Input.is_action_just_pressed("fire"):
		
		melee_anim.play("Attack")
		melee_anim.queue("Return")
	if Input.is_action_just_pressed("fire"):
		for body in hitbox.get_overlapping_bodies():
			if body.is_in_group("Enemy"):
				body.health -= melee_damage
				
func candle():
	melee_anim.play("Burn")	
	
func _process(delta):
	for body in killbox.get_overlapping_bodies():
		if body.is_in_group("Enemyzone"):
			health -= 0.05
			
			$TextureProgress.value = health
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		
func _input(event):

	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * mouse_sensitivity
		camera_pivot.rotation_degrees.x -= event.relative.y * mouse_sensitivity
		camera_pivot.rotation_degrees.x = clamp(camera_pivot.rotation_degrees.x, min_pitch, max_pitch)

func running():
	if Input.is_action_pressed("run"):
		speed = 10
		acceleration = 15
	else:
		speed = 7
		acceleration = 10
func _physics_process(delta):
	running()
	mount()
	melee()
	handle_movement(delta)


func handle_movement(delta):
	var direction = Vector3()
	
	if Input.is_action_pressed("w"):
		direction -= transform.basis.z
	
	if Input.is_action_pressed("s"):
		direction += transform.basis.z
		
	if Input.is_action_pressed("a"):
		direction -= transform.basis.x
	
	if Input.is_action_pressed("d"):
		direction += transform.basis.x
	
	direction = direction.normalized()
	
	var accel = acceleration if is_on_floor() else air_acceleration
	velocity = velocity.linear_interpolate(direction * speed, accel * delta)
	
	if is_on_floor():
		y_velocity = -0.01
	else:
		y_velocity = clamp(y_velocity - gravity, -max_terminal_velocity, max_terminal_velocity)

	velocity.y = y_velocity
	velocity = move_and_slide(velocity, Vector3.UP)
func mount():
	if mount == 1:
		transform.origin  = fish.transform.origin 
var ap = 0

func _on_Fishman_grab():
	if Input.is_action_just_pressed("mount"):
		ap += 1
	if Input.is_action_pressed("mount") and ap == 1:
			mount = 1
			timespressed = 0
			ap = 1
	else:
		if Input.is_action_pressed("mount") and ap == 2:
			mount = 0
			ap = 0


	
	

