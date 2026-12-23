extends Node

signal bird_removed
signal bird_sleeping
signal point_scored(points: int)
signal points_changed(current_score: int)
signal level_completed(points: int, stars: int, level_num: int)
signal level_failed


func emit_bird_removed() -> void:
	bird_removed.emit()


func emit_bird_sleeping() -> void:
	bird_sleeping.emit()
	

func emit_point_scored(points: int) -> void:
	point_scored.emit(points)


func emit_points_changed(current_score: int) -> void:
	points_changed.emit(current_score)
	

func emit_level_completed(points: int, stars: int, level_num: int) -> void:
	level_completed.emit(points, stars, level_num)
	
	
func emit_level_failed() -> void:
	level_failed.emit()
