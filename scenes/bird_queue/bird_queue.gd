class_name BirdQueue
extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
@onready var squeak_sound: AudioStreamPlayer2D = $SqueakSound


var anim_names: Array[String]


func _ready() -> void:
	anim_names.assign(animation_player.get_animation_list())
	anim_names.erase("RESET")
	start_timer()


func start_timer() -> void:
	timer.wait_time = randf_range(2.0, 3.5)
	timer.start()


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	start_timer()


func _on_timer_timeout() -> void:
	squeak_sound.pitch_scale = randf_range(1.3, 1.8)
	animation_player.play(anim_names.pick_random())
