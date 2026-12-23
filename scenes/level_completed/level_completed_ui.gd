extends PanelContainer


func _ready() -> void:
	hide()
	SignalHub.level_completed.connect(on_level_completed)


func on_level_completed(points: int, stars: int, level_num: int) -> void:
	show()
