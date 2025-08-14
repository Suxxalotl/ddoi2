extends Spatial


# Declare member variables here. Examples:
# var a = 2
onready var hitbox2 = $Hitbox2
onready var hitbox = $Hitbox
var proct = 0
var procter = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _physics_process(delta):

		
	if proct == 1:
		$AnimationPlayer.play("lightD")
	if procter == 1:
		$AnimationPlayer.play("SpiderScurry")


func _process(delta):
	
	for area in hitbox.get_overlapping_bodies():
		if area.is_in_group("Player"):

			proct += 1
	for area in hitbox2.get_overlapping_bodies():
		if area.is_in_group("Player"):

			procter += 1
