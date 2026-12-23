extends PanelContainer

@onready var level_label: Label = $VBoxContainer/LevelLabel
@onready var score_label: Label = $VBoxContainer/ScorePanel/VBoxContainer/ScoreLabel
@onready var jingle: AudioStreamPlayer2D = $Jingle
@onready var h_box_container: HBoxContainer = $HBoxContainer
@onready var next_level_button: UIButton = $VBoxContainer/HBoxContainer/NextLevelButton

@export_file_path("*.tscn") var navigate_path: String

const STAR = preload("uid://dfb2pba3mlubo")


func _ready() -> void:
	next_level_button.navigate_path = navigate_path
	hide()
	SignalHub.level_completed.connect(on_level_completed)


func on_level_completed(points: int, stars: int, level_num: int) -> void:
	show()
	
	score_label.text = "%05d" % points
	level_label.text = "LEVEL %d" % level_num
	
	for i in stars:
		await get_tree().create_timer(0.6).timeout
		h_box_container.get_child(i).texture = STAR
		jingle.play()
	
	
