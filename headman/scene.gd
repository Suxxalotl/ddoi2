extends KinematicBody

var upsettone = preload("res://AudioFiles/unheadedman/Insane_babbling (1).mp3")
onready var hitbox = $hitbox
# var b = "text"
var target = null
var proct = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	yield(owner, "ready")
	target = owner.fish
	
func _physics_process(delta):
	if proct >= 2:
		
		look_at(target.global_transform.origin, Vector3.UP)
		self.rotate_object_local(Vector3(0,1,0), 3.14)
		
	if proct == 1:
			if !$AudioStreamPlayer.is_playing():
				$AudioStreamPlayer.stream = upsettone
				$AudioStreamPlayer.play()
	


func _process(delta):
	
	for area in hitbox.get_overlapping_bodies():
		if area.is_in_group("Player"):

			proct += 1
