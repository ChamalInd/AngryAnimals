extends Node

@export var bird_scene: PackedScene
@onready var bird_spawn: Marker2D = $BirdSpawn
@onready var settle_timer: Timer = $SettleTimer
@onready var birde_cam: BirdieCam = $BirdeCam


func _ready() -> void:
	SignalHub.bird_removed.connect(on_bird_die)
	

func spawn_bird() -> void:
	if (!bird_scene): 
		return
		
	var new_bird: AngryBird = bird_scene.instantiate()
	new_bird.position = bird_spawn.global_position
	add_child(new_bird)
	birde_cam.target = new_bird
	

func on_bird_die() -> void:
	settle_timer.start()


func _on_settle_timer_timeout() -> void:
	spawn_bird()


func _on_temp_wall_body_entered(body: Node2D) -> void:
	if (body is AngryBird):
		body.die()
