extends RigidBody2D


@export var health: float = 100.0
@export var damage_threshold: float = 150.0
@export var damage_scale: float = 0.15
@export var points: int = 200

@export var score_label: PackedScene

@onready var label: Label = $Label
@onready var settle_timer: Timer = $SettleTimer
@onready var break_sound: AudioStreamPlayer2D = $BreakSound


func _ready() -> void:
	SignalHub.bird_sleeping.connect(on_bird_sleeping)
	

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if (not settle_timer.is_stopped()):
		return
		
	for ci in state.get_contact_count():
		var imp: float = state.get_contact_impulse(ci).length()
		if (imp > damage_threshold):
			health -= (imp - damage_threshold) * damage_scale
			if (health < 0):
				destroy()
	
func _process(_delta: float) -> void:
	label.text = "%d" % health
	
	
func destroy() -> void:
	hide()
	collision_layer = 0
	collision_mask = 0
	set_freeze_enabled.call_deferred(true)
	break_sound.play()
	SignalHub.emit_point_scored(points)
	
	create_score_label()
	

func create_score_label() -> void:
	var score: ScoreLabel = score_label.instantiate()
	score.position = global_position
	score.text = "%d" % points
	get_tree().current_scene.add_child(score)
	
	
func on_bird_sleeping() -> void:
	sleeping = false


func _on_break_sound_finished() -> void:
	queue_free()
