extends Control

@onready var score_label: Label = $MarginContainer/ScoreLabel


func _ready() -> void:
	SignalHub.points_changed.connect(on_points_changed)


func on_points_changed(current_score: int) -> void:
	score_label.text = "Score:\n%05d" % current_score
