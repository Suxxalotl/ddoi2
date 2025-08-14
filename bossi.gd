extends KinematicBody

var proct = 0
var dead  = false
var run_speed = 9

var upsettone = preload("res://AudioFiles/breakcore_in_the_local_mall.mp3")

onready var hitbox = $Hitbox
onready var killzone = $killzone
onready var SAVE_KEY: String = "enemy_" + name

var velocity = Vector2.ZERO
var target = null

signal chaseStarted
var laughter = false

func _ready():
	yield(owner, "ready")
	target = owner.fish
	$AnimationPlayer.play("idle")
	
func _physics_process(delta):
	if proct == 1:
		if dead == false:
			
			if laughter == true:
			
				emit_signal("chaseStarted")
				laughter = false
				
			$AnimationPlayer.play("crawl")
			velocity = Vector2.ZERO
			
			if target:
				velocity = (target.transform.origin - transform.origin).normalized() * run_speed
			look_at(target.global_transform.origin, Vector3.UP)
			self.rotate_object_local(Vector3(0,1,0), 3.14)
			velocity = move_and_slide(velocity)
			
			if !$AudioStreamPlayer.is_playing():
				$AudioStreamPlayer.stream = upsettone
				$AudioStreamPlayer.play()
	
	if dead == true:
		$AudioStreamPlayer.stop()

func _process(delta):
	if dead == false:
		for area in killzone.get_overlapping_bodies():
			if area.is_in_group("Player"):
				get_tree().change_scene("res://bosskill.tscn")
		for area in hitbox.get_overlapping_bodies():
			if area.is_in_group("Player"):
			
				proct = 1




func _on_victory_Box_bossKill():
	dead = true
	$AnimationPlayer.play("death")

var oneshot = false
func _on_Hitbox_body_entered(body):
	if body.name == "Player":
		if oneshot == false:
			laughter = true
			oneshot = true
	
