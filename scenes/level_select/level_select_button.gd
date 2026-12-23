extends PanelContainer

@export var level_number: int = 0

@onready var level_label: Label = $VBoxContainer/LevelLabel
@onready var score_label: Label = $VBoxContainer/ScoreLabel
@onready var h_box_container: HBoxContainer = $VBoxContainer/HBoxContainer
const STAR = preload("uid://dfb2pba3mlubo")


func _ready() -> void:
	level_label.text = "%d" % level_number
	score_label.text = "%05d" % ScoreManager.get_level_best_score(level_number)
	var stars: int = ScoreManager.get_level_best_stars(level_number)
	
	for i in stars:
		h_box_container.get_child(i).texture = STAR
	

func _gui_input(event: InputEvent) -> void:
	if (event.is_action_pressed("drag")):
		var level_path: String = "res://scenes/level_base/level_%d.tscn" % level_number
		
		if (not ResourceLoader.exists(level_path)): return
		
		get_tree().change_scene_to_file(level_path)
