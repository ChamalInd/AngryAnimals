extends Node

signal bird_removed
signal bird_sleeping


func emit_bird_removed() -> void:
	bird_removed.emit()


func emit_bird_sleeping() -> void:
	bird_sleeping.emit()
