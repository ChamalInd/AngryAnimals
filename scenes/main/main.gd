extends Control

const MUSIC_OFF = preload("uid://cpkykw63vsfvh")
const MUSIC_ON = preload("uid://bltq7nhv4gkt4")

@export var sound_array: Array[AudioStream]

@onready var mute_button: UIButton = $MarginContainer/HBoxContainer/MuteButton
@onready var effects: AudioStreamPlayer2D = $Effects
@onready var effect_timer: Timer = $EffectTimer


func _ready() -> void:
	var randomizer: AudioStreamRandomizer = AudioStreamRandomizer.new()
	for stream in sound_array:
		randomizer.add_stream(-1, stream)
	randomizer.playback_mode = AudioStreamRandomizer.PLAYBACK_RANDOM
	effects.stream = randomizer


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_mute_button_pressed() -> void:
	if (AudioServer.is_bus_mute(0)):
		AudioServer.set_bus_mute(0, false)
		mute_button.icon.texture = MUSIC_ON
	else:
		AudioServer.set_bus_mute(0, true)
		mute_button.icon.texture = MUSIC_OFF


func _on_effect_timer_timeout() -> void:
	effects.play()
	effect_timer.wait_time = randf_range(1, 2)
