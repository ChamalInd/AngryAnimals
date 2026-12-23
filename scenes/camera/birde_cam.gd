class_name BirdieCam
extends Camera2D


@export var pan_speed: float = 400.0

var target:AngryBird


func _physics_process(delta: float) -> void:
	var move: float = Input.get_axis("ui_left", "ui_right")
	
	var target_ok:bool = is_instance_valid(target) and target.is_visible_in_tree()
	
	if (target_ok and not target.freeze):
		global_position.x = target.global_position.x
		return
	
	if (not is_zero_approx(move)):
		global_position.x = get_screen_center_position().x + move * pan_speed * delta
		return
	
	if (target_ok):
		global_position = global_position.move_toward(
			target.global_position, pan_speed * delta
		)
