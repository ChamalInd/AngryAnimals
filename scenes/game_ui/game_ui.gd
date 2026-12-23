extends Control

@onready var score_label: Label = $MarginContainer/ScoreLabel
@onready var level_failed_panel_container: PanelContainer = $LevelFailedPanelContainer


func _ready() -> void:
	level_failed_panel_container.hide()
	SignalHub.points_changed.connect(on_points_changed)
	SignalHub.level_failed.connect(on_level_faield)


func on_points_changed(current_score: int) -> void:
	score_label.text = "Score:\n%05d" % current_score


func on_level_faield() -> void:
	level_failed_panel_container.show()
