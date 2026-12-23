extends PanelContainer

@export var level_number: int = 0

@onready var level_label: Label = $VBoxContainer/LevelLabel


func _ready() -> void:
	level_label.text = "%d" % level_number
	

func _gui_input(event: InputEvent) -> void:
	if (event.is_action_pressed("drag")):
		var level_path: String = "res://scenes/level_base/level_%d.tscn" % level_number
		
		if (not ResourceLoader.exists(level_path)): return
		
		get_tree().change_scene_to_file(level_path)
