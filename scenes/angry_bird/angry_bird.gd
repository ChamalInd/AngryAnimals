class_name AngryBird
extends RigidBody2D

@onready var label: Label = $Label
@onready var stretching: AudioStreamPlayer2D = $Stretching

const DRAG_MIN: Vector2 = Vector2(-60, 0)
const DRAG_MAX: Vector2 = Vector2(0, 60)

var _is_dragging: bool = false
var _start: Vector2 = Vector2.ZERO
var _drag_delta: Vector2 = Vector2.ZERO
var _previous_drag_delta: Vector2 = Vector2.ZERO
var _drag_start: Vector2 = Vector2.ZERO

func _ready() -> void:
	_start = position


func _process(_delta: float) -> void:
	var debug_str: String = "FR: %s SL: %s\nDRAG: %s" % [freeze, sleeping, _is_dragging]
	label.text = debug_str


func _physics_process(_delta: float) -> void:
	if (_is_dragging):
		handle_dragging()


func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if (event.is_action_pressed("drag") and not _is_dragging):
		_is_dragging = true
		_drag_start = get_global_mouse_position()


func handle_dragging() -> void:
	_drag_delta = get_global_mouse_position() - _drag_start
	_drag_delta = _drag_delta.clamp(DRAG_MIN, DRAG_MAX)
	
	if (not (_previous_drag_delta - _drag_delta).is_zero_approx() and not stretching.playing):
		stretching.play()
	
	position = _start + _drag_delta
	_previous_drag_delta = _drag_delta
