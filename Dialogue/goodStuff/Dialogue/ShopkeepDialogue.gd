extends CanvasLayer

export(String, FILE, "npc.json") var dialogue_file

var dialogues = []
var audioToPlay = ["res://audio/Hello_stranger_1.mp3", "res://audio/recap_2.mp3", "res://audio/controls_1.mp3", "res://audio/one_quick_thing.mp3", "res://audio/come_to_me_1.mp3", "res://audio/look_only_2.mp3"]
var current_dialogue_id = 0

func _ready():
	play()
	
	
func play():
	dialogues = load_dialogue()
	
	current_dialogue_id = -1
	next_line()
	

func _input(event):
	if event.is_action_pressed("e"):
		next_line()
		
func next_line():
	current_dialogue_id += 1
	
	var file = File.new()
	if file.file_exists(audioToPlay[current_dialogue_id]):
		file.open(audioToPlay[current_dialogue_id], file.READ)
		var buffer = file.get_buffer(file.get_len())
		var stream = AudioStreamMP3.new()
		stream.data = buffer
		var audio = get_node("AudioStreamPlayer")
		audio.stream = stream
		audio.play()
		
	if current_dialogue_id >= len(dialogues):
		return
	$NinePatchRect/Name.text = dialogues[current_dialogue_id]['name']
	$NinePatchRect/Message.text = dialogues[current_dialogue_id]['text']
	
func load_dialogue():
	var file = File.new()
	if file.file_exists(dialogue_file):
		file.open(dialogue_file, file.READ)
		return parse_json(file.get_as_text())
