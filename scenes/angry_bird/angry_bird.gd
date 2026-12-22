class_name AngryBird
extends RigidBody2D

@onready var label: Label = $Label


func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	var debug_str: String = "FR: %s SL: %s" % [freeze, sleeping]
	label.text = debug_str
