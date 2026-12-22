class_name AngryBird
extends RigidBody2D

@onready var label: Label = $Label
@onready var stretching_sound: AudioStreamPlayer2D = $StretchingSound
@onready var fly_sound: AudioStreamPlayer2D = $FlySound
@onready var launch_sound: AudioStreamPlayer2D = $LaunchSound
@onready var speech: AudioStreamPlayer2D = $Speech
@onready var rest_timer: Timer = $RestTimer

@export var puf_scene: PackedScene

const DRAG_MIN: Vector2 = Vector2(-60, 0)
const DRAG_MAX: Vector2 = Vector2(0, 60)
const REST: float = 5.0
const IMPULSE: float = 15.0

var _is_dragging: bool = false
var _is_dead: bool = false
var _start: Vector2 = Vector2.ZERO
var _drag_delta: Vector2 = Vector2.ZERO
var _previous_drag_delta: Vector2 = Vector2.ZERO
var _drag_start: Vector2 = Vector2.ZERO


func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_released("drag") and _is_dragging):
		start_release()


func _ready() -> void:
	_start = position


func _process(_delta: float) -> void:
	var debug_str: String = "FR: %s SL: %s\nDRAG: %s" % [freeze, sleeping, _is_dragging]
	debug_str += "DS: %.0v DD: %.0v\n" % [_drag_start, _drag_delta]
	debug_str += "LV: %.2f" % linear_velocity.length()
	label.text = debug_str


func _physics_process(_delta: float) -> void:
	if (_is_dragging and freeze):
		handle_dragging()
		
	elif (not _is_dragging and not freeze):
		handle_rest()


func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if (event.is_action_pressed("drag") and not _is_dragging):
		_is_dragging = true
		_drag_start = get_global_mouse_position()


func handle_rest() -> void:
	if (linear_velocity.length() < REST):
		if (rest_timer.is_stopped()):
			rest_timer.start()
	else:
		rest_timer.stop()


func handle_dragging() -> void:
	_drag_delta = get_global_mouse_position() - _drag_start
	_drag_delta = _drag_delta.clamp(DRAG_MIN, DRAG_MAX)
	
	if (not (_previous_drag_delta - _drag_delta).is_zero_approx() and not stretching_sound.playing):
		stretching_sound.play()
	
	position = _start + _drag_delta
	_previous_drag_delta = _drag_delta


func start_release() -> void:
	freeze = false
	_is_dragging = false
	apply_central_impulse(_drag_delta * -1 * IMPULSE)
	
	fly_sound.play()
	launch_sound.play()


func die() -> void:
	if (_is_dead):
		return
		
	_is_dead = true
	
	SignalHub.emit_bird_removed()
	
	var new_puff: Puff = puf_scene.instantiate()
	new_puff.position = global_position
	get_tree().current_scene.add_child(new_puff)
	
	queue_free()


func _on_body_entered(_body: Node) -> void:
	if (not speech.playing):
		speech.pitch_scale = randf_range(1.4, 1.8)
		speech.play()


func _on_rest_timer_timeout() -> void:
	die()


func _on_sleeping_state_changed() -> void:
	if (sleeping):
		SignalHub.emit_bird_sleeping()
		die()
