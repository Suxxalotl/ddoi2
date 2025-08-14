extends KinematicBody


onready var hitbox = $hitbox

var target = null
var proct = 0


func _ready():
	yield(owner, "ready")
	target = owner.fish
	
func _physics_process(delta):
	if proct >= 2:
		
		look_at(target.global_transform.origin, Vector3.UP)


func _process(delta):
	
	for area in hitbox.get_overlapping_bodies():
		if area.is_in_group("Player"):

			proct += 1


func _on_bossi_chaseStarted():
	$AnimationPlayer.play("changeFace")
	$AudioStreamPlayer3D.play()
