extends Node

signal bird_removed

func emit_bird_removed() -> void:
	bird_removed.emit()
